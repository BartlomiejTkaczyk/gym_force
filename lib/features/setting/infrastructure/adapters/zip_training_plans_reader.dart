import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:health_force_mockup/core/errors/app_error.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/domain/entities/training_plan.dart';
import 'package:health_force_mockup/features/setting/domain/entities/training_plans_import.dart';
import 'package:health_force_mockup/features/setting/domain/errors/training_plans_file_error.dart';
import 'package:health_force_mockup/features/setting/domain/ports/training_plans_reader.dart';
import 'package:health_force_mockup/shared/logging/app_log.dart';
import 'package:uuid/uuid.dart';

/// Reads training plans from a ZIP archive: `plans.json` and the photos it
/// names, e.g.
///
/// ```json
/// {
///   "format": "health-force-training-plans",
///   "version": 1,
///   "plans": [
///     {
///       "plan": "A",
///       "focus": "Nogi, klatka, plecy",
///       "exercises": [
///         {
///           "name": "Suwnica",
///           "sets": 3,
///           "reps": "8–12",
///           "restSeconds": 150,
///           "howTo": ["Oprzyj plecy.", "Wypchnij platformę."],
///           "videoUrl": "https://www.youtube.com/results?search_query=suwnica",
///           "photos": [{"file": "photos/suwnica.jpg", "caption": "Leg Press"}]
///         }
///       ]
///     }
///   ]
/// }
/// ```
///
/// `focus`, `howTo`, `videoUrl`, `photos` and a photo's `caption` may be left
/// out. `plans.json` may sit in a folder of the archive; the photo paths are
/// then relative to that folder. A plan's letter comes once at most.
final class ZipTrainingPlansReader implements TrainingPlansReader {
  const ZipTrainingPlansReader();

  static const format = 'health-force-training-plans';
  static const version = 1;

  static const _plansFile = 'plans.json';
  static const _maxPlansBytes = 1024 * 1024;
  static const _maxPhotoBytes = 5 * 1024 * 1024;

  @override
  Future<Result<TrainingPlansImport>> read(Uint8List bytes) async {
    try {
      return Ok(_read(bytes));
    } on TrainingPlansFileError catch (error) {
      // A wrong file, not a failure of the app: not logged.
      return Err(error);
    } on Object catch (error, stackTrace) {
      // The type only: the message may quote the file.
      appLog.error(
        'Reading training plans failed: ${error.runtimeType} → '
        'UnexpectedError',
        null,
        stackTrace,
      );
      return Err(UnexpectedError(cause: error, stackTrace: stackTrace));
    }
  }

  TrainingPlansImport _read(Uint8List bytes) {
    // The decoder takes any bytes without a ZIP's start for an empty archive.
    if (bytes.length < 4 || bytes[0] != 0x50 || bytes[1] != 0x4B) {
      throw const TrainingPlansFileError(TrainingPlansFileProblem.notArchive);
    }
    final Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(bytes);
    } on Object catch (error, stackTrace) {
      throw TrainingPlansFileError(
        TrainingPlansFileProblem.notArchive,
        cause: error,
        stackTrace: stackTrace,
      );
    }

    final plansFile = _findPlans(archive);
    if (plansFile == null) {
      throw const TrainingPlansFileError(TrainingPlansFileProblem.noPlans);
    }
    if (plansFile.size > _maxPlansBytes) {
      throw const TrainingPlansFileError(
        TrainingPlansFileProblem.unknownFormat,
      );
    }
    final Object? json;
    try {
      json = jsonDecode(utf8.decode(plansFile.content));
    } on FormatException catch (error, stackTrace) {
      throw TrainingPlansFileError(
        TrainingPlansFileProblem.unknownFormat,
        cause: error,
        stackTrace: stackTrace,
      );
    }

    final folder = plansFile.name.substring(
      0,
      plansFile.name.length - _plansFile.length,
    );
    return _PlansJson(archive, folder).read(json);
  }

  /// `plans.json` at the top of the archive, or else in one of its folders.
  static ArchiveFile? _findPlans(Archive archive) {
    final found = [
      for (final file in archive.files)
        if (file.isFile &&
            !file.name.startsWith('__MACOSX/') &&
            (file.name == _plansFile || file.name.endsWith('/$_plansFile')))
          file,
    ]..sort((a, b) => a.name.length.compareTo(b.name.length));
    return found.firstOrNull;
  }
}

/// The contents of `plans.json`, read into plans; collects the pictures of
/// their photos on the way.
final class _PlansJson {
  _PlansJson(this._archive, this._folder);

  final Archive _archive;

  /// Where `plans.json` is, e.g. "plany/"; empty at the top.
  final String _folder;

  final _images = <String, Uint8List>{};

  TrainingPlansImport read(Object? json) {
    if (json is! Map<String, Object?> ||
        json['format'] != ZipTrainingPlansReader.format ||
        json['version'] != ZipTrainingPlansReader.version) {
      throw const TrainingPlansFileError(
        TrainingPlansFileProblem.unknownFormat,
      );
    }
    final plans = json['plans'];
    if (plans is! List<Object?> || plans.isEmpty) {
      throw const TrainingPlansFileError(
        TrainingPlansFileProblem.invalidData,
        field: 'plans',
      );
    }

    final read = <TrainingPlan>[];
    for (final entry in plans) {
      final plan = _plan(entry);
      if (read.any((other) => other.id == plan.id)) {
        throw TrainingPlansFileError(
          TrainingPlansFileProblem.invalidData,
          plan: plan.id.letter,
          field: 'plan',
        );
      }
      read.add(plan);
    }
    return TrainingPlansImport(plans: read, images: _images);
  }

  TrainingPlan _plan(Object? json) {
    if (json is! Map<String, Object?>) {
      throw const TrainingPlansFileError(
        TrainingPlansFileProblem.invalidData,
        field: 'plans',
      );
    }
    final letter = json['plan'];
    final id = letter is String ? TrainingPlanId.fromLetter(letter) : null;
    if (id == null) {
      throw const TrainingPlansFileError(
        TrainingPlansFileProblem.invalidData,
        field: 'plan',
      );
    }

    TrainingPlansFileError invalid(String field) => TrainingPlansFileError(
      TrainingPlansFileProblem.invalidData,
      plan: id.letter,
      field: field,
    );

    final focus = json['focus'] ?? '';
    if (focus is! String) throw invalid('focus');
    final exercises = json['exercises'];
    if (exercises is! List<Object?>) throw invalid('exercises');

    return TrainingPlan(
      id: id,
      focus: focus.trim(),
      exercises: [
        for (final (index, exercise) in exercises.indexed)
          _exercise(exercise, plan: id.letter, number: index + 1),
      ],
    );
  }

  PlanExercise _exercise(
    Object? json, {
    required String plan,
    required int number,
  }) {
    TrainingPlansFileError invalid(String field) => TrainingPlansFileError(
      TrainingPlansFileProblem.invalidData,
      plan: plan,
      exercise: number,
      field: field,
    );

    if (json is! Map<String, Object?>) throw invalid('exercises');
    final name = json['name'];
    if (name is! String || name.trim().isEmpty) throw invalid('name');
    final sets = json['sets'];
    if (sets is! int || !PlanExercise.setsRange.contains(sets)) {
      throw invalid('sets');
    }
    final reps = json['reps'];
    if (reps is! String || reps.trim().isEmpty) throw invalid('reps');
    final rest = json['restSeconds'];
    if (rest is! int || !PlanExercise.restRange.contains(rest)) {
      throw invalid('restSeconds');
    }

    final howTo = switch (json['howTo']) {
      null => '',
      final String text => text.trim(),
      final List<Object?> steps when steps.every((step) => step is String) =>
        steps.cast<String>().map((step) => step.trim()).join('\n'),
      _ => throw invalid('howTo'),
    };

    final videoUrl = switch (json['videoUrl']) {
      null => null,
      final String url when url.trim().isEmpty => null,
      // Only a web page: the link is opened as it is.
      final String url when _isWebPage(url.trim()) => url.trim(),
      _ => throw invalid('videoUrl'),
    };

    final photos = json['photos'] ?? const <Object?>[];
    if (photos is! List<Object?> || photos.length > PlanExercise.maxPhotos) {
      throw invalid('photos');
    }

    return PlanExercise(
      id: const Uuid().v4(),
      name: name.trim(),
      sets: sets,
      reps: reps.trim(),
      howTo: howTo,
      videoUrl: videoUrl,
      restSeconds: rest,
      photos: [
        for (final photo in photos)
          _photo(photo, plan: plan, number: number, invalid: invalid),
      ],
    );
  }

  ExercisePhoto _photo(
    Object? json, {
    required String plan,
    required int number,
    required TrainingPlansFileError Function(String field) invalid,
  }) {
    if (json is! Map<String, Object?>) throw invalid('photos');
    final path = json['file'];
    if (path is! String || path.trim().isEmpty) throw invalid('file');
    final caption = json['caption'] ?? '';
    if (caption is! String) throw invalid('caption');

    TrainingPlansFileError wrong(TrainingPlansFileProblem problem) =>
        TrainingPlansFileError(
          problem,
          plan: plan,
          exercise: number,
          file: path,
        );

    final file = _archive.findFile('$_folder${path.trim()}');
    if (file == null || !file.isFile) {
      throw wrong(TrainingPlansFileProblem.missingPhoto);
    }
    if (file.size > ZipTrainingPlansReader._maxPhotoBytes) {
      throw wrong(TrainingPlansFileProblem.invalidPhoto);
    }
    final bytes = file.readBytes();
    if (bytes == null || !_isPicture(bytes)) {
      throw wrong(TrainingPlansFileProblem.invalidPhoto);
    }

    final id = const Uuid().v4();
    // A copy, so the picture does not keep the whole archive in memory.
    _images[id] = Uint8List.fromList(bytes);
    return ExercisePhoto(id: id, caption: caption.trim());
  }

  static bool _isWebPage(String url) {
    final uri = Uri.tryParse(url);
    return uri != null &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty;
  }

  /// Whether [bytes] start like a JPEG, PNG or WebP picture.
  static bool _isPicture(Uint8List bytes) {
    bool startsWith(List<int> signature, [int offset = 0]) {
      if (bytes.length < offset + signature.length) return false;
      for (var i = 0; i < signature.length; i++) {
        if (bytes[offset + i] != signature[i]) return false;
      }
      return true;
    }

    return startsWith(const [0xFF, 0xD8, 0xFF]) ||
        startsWith(const [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]) ||
        (startsWith(ascii.encode('RIFF')) &&
            startsWith(ascii.encode('WEBP'), 8));
  }
}
