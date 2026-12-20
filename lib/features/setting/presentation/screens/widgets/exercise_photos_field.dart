import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/setting/domain/entities/training_plan.dart';
import 'package:gym_force/features/setting/presentation/providers/exercise_photo_image_provider.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The photos of an exercise in a row, in the order of the gallery, each with
/// its caption, and a tile to add more while there is room.
///
/// A tap on a photo swaps it for another, ✕ removes it.
class ExercisePhotosField extends StatelessWidget {
  const ExercisePhotosField({
    super.key,
    required this.exerciseName,
    required this.photos,
    required this.onAdded,
    required this.onReplaced,
    required this.onCaptionChanged,
    required this.onRemoved,
  });

  /// Names the photos for screen readers.
  final String exerciseName;
  final List<ExercisePhoto> photos;
  final VoidCallback onAdded;

  /// Called with the id of the photo tapped.
  final ValueChanged<String> onReplaced;
  final void Function(String photoId, String caption) onCaptionChanged;
  final ValueChanged<String> onRemoved;

  static const _width = 96.0;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    spacing: 4,
    children: [
      ExcludeSemantics(
        child: Text(
          context.l10n.settingPlanPhotoCount(
            photos.length,
            PlanExercise.maxPhotos,
          ),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.inkMuted,
          ),
        ),
      ),
      // Edge to edge of the open exercise, so photos slide out of view.
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            for (final (index, photo) in photos.indexed)
              SizedBox(
                key: ValueKey(photo.id),
                width: _width,
                child: _PhotoTile(
                  photo: photo,
                  number: index + 1,
                  onTap: () => onReplaced(photo.id),
                  onCaptionChanged: (caption) =>
                      onCaptionChanged(photo.id, caption),
                  onRemoved: () => onRemoved(photo.id),
                ),
              ),
            if (photos.length < PlanExercise.maxPhotos)
              SizedBox(
                width: _width,
                child: _AddTile(exerciseName: exerciseName, onTap: onAdded),
              ),
          ],
        ),
      ),
    ],
  );
}

const _tileRadius = BorderRadius.all(Radius.circular(12));

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({
    required this.photo,
    required this.number,
    required this.onTap,
    required this.onCaptionChanged,
    required this.onRemoved,
  });

  final ExercisePhoto photo;
  final int number;
  final VoidCallback onTap;
  final ValueChanged<String> onCaptionChanged;
  final VoidCallback onRemoved;

  @override
  Widget build(BuildContext context) {
    final caption = photo.caption.trim();
    final named = caption.isEmpty
        ? context.l10n.commonPhotoNumber(number)
        : context.l10n.settingPlanPhotoWithCaption(number, caption);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 4,
      children: [
        AspectRatio(
          aspectRatio: 4 / 3,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Semantics(
                button: true,
                label: context.l10n.settingPlanPhotoReplaceLabel(named),
                // Leaving out what is below takes its tap away from screen
                // readers too.
                excludeSemantics: true,
                onTap: onTap,
                child: GestureDetector(
                  onTap: onTap,
                  child: ClipRRect(
                    borderRadius: _tileRadius,
                    child: _PhotoImage(photoId: photo.id),
                  ),
                ),
              ),
              Positioned(
                top: 4,
                right: 4,
                child: Semantics(
                  button: true,
                  label: context.l10n.settingPlanPhotoRemoveLabel(named),
                  // Leaving out what is below takes its tap away from screen
                  // readers too.
                  excludeSemantics: true,
                  onTap: onRemoved,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: onRemoved,
                    child: Container(
                      width: 24,
                      height: 24,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.night900.withValues(alpha: 0.6),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 14,
                        color: Color(0xFFFFFFFF),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        _CaptionField(
          label: context.l10n.settingPlanPhotoCaptionLabel(number),
          value: photo.caption,
          onChanged: onCaptionChanged,
        ),
      ],
    );
  }
}

/// The picture, read when shown; a plain tile while it is read or when it
/// cannot be.
class _PhotoImage extends ConsumerWidget {
  const _PhotoImage({required this.photoId});

  final String photoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final image = ref.watch(exercisePhotoImageProvider(photoId)).value;
    // Decoded at the size shown, not at the size stored.
    final cacheWidth =
        (ExercisePhotosField._width * MediaQuery.devicePixelRatioOf(context))
            .round();

    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x14292B26),
        borderRadius: _tileRadius,
        border: Border.all(color: const Color(0x1A292B26)),
      ),
      child: image == null
          ? const SizedBox.expand()
          : Image.memory(
              image,
              fit: BoxFit.cover,
              cacheWidth: cacheWidth,
              gaplessPlayback: true,
            ),
    );
  }
}

class _AddTile extends StatelessWidget {
  const _AddTile({required this.exerciseName, required this.onTap});

  final String exerciseName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: context.l10n.settingPlanPhotosAddLabel(exerciseName),
    // Leaving out what is below takes its tap away from screen readers too.
    excludeSemantics: true,
    onTap: onTap,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 4 / 3,
        child: CustomPaint(
          painter: const _DashedBorderPainter(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 2,
            children: [
              const Icon(
                Icons.add_photo_alternate_outlined,
                size: 20,
                color: AppColors.brand600,
              ),
              Text(
                context.l10n.commonAdd,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.brand600,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// A dashed rounded frame, as for a place still empty.
class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x26292B26)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final outline = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(1),
          const Radius.circular(12),
        ),
      );
    for (final metric in outline.computeMetrics()) {
      for (var start = 0.0; start < metric.length; start += 9) {
        canvas.drawPath(metric.extractPath(start, start + 5), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldDelegate) => false;
}

/// A small field for a caption. While the user types it keeps its own text;
/// otherwise it shows [value].
class _CaptionField extends HookWidget {
  const _CaptionField({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;

  static const _style = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController(text: value);
    final focusNode = useFocusNode();
    final typing = useListenableSelector(focusNode, () => focusNode.hasFocus);

    useEffect(() {
      if (!typing && controller.text != value) controller.text = value;
      return null;
    }, [value, typing]);

    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: const Color(0xB3FFFFFF),
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        border: Border.all(color: const Color(0x1A292B26)),
      ),
      child: Semantics(
        label: label,
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          textCapitalization: TextCapitalization.sentences,
          cursorColor: AppColors.brand600,
          style: _style,
          decoration: InputDecoration.collapsed(
            hintText: context.l10n.settingPlanPhotoCaption,
            hintStyle: _style.copyWith(
              fontWeight: FontWeight.w400,
              color: AppColors.inkSubtle,
            ),
          ),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
