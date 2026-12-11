import 'dart:math' as math;

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/progress_photo.dart';
import 'package:health_force_mockup/features/kpi/domain/values/calendar_day.dart';
import 'package:health_force_mockup/features/kpi/presentation/formatters/kpi_format.dart';
import 'package:health_force_mockup/features/kpi/presentation/screens/widgets/card_head.dart';
import 'package:health_force_mockup/features/kpi/presentation/screens/widgets/photo_picture.dart';
import 'package:health_force_mockup/features/kpi/presentation/screens/widgets/photos_timeline.dart';
import 'package:health_force_mockup/features/kpi/presentation/screens/widgets/photos_veil.dart';
import 'package:health_force_mockup/features/kpi/presentation/screens/widgets/swap_in.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/formatters/plural.dart';
import 'package:health_force_mockup/shared/ui/glass_card.dart';
import 'package:material_ui/material_ui.dart';

/// Zdjęcia sylwetki on the full view of KPI: the photos by session, a
/// session being the photos of one day.
///
/// - "Start" and "Teraz" side by side, the first session and the newest,
///   once there are more sessions than fit in the timeline.
/// - The timeline: every session as a column, the date and the plan's week
///   over its photos, oldest on the left. Three columns fit, the rest
///   scroll, starting at the newest.
///
/// The gallery is hidden behind a veil until it is swiped away, unless it
/// [startsShown]; "Ukryj" hides it again. A tap on a photo shows it large,
/// with a way to remove it.
class PhotosCard extends HookWidget {
  const PhotosCard({
    super.key,
    required this.photos,
    required this.planStartDate,
    required this.everyDays,
    required this.startsShown,
    required this.onRemove,
  });

  /// Every photo, oldest day first.
  final List<ProgressPhoto> photos;

  /// The start of the plan; null until the user sets it.
  final DateTime? planStartDate;

  /// The days between two sessions.
  final int everyDays;

  /// Whether the photos show without being asked for.
  final bool startsShown;

  /// Called with the id of the photo to remove.
  final ValueChanged<String> onRemove;

  /// "Co 2 tygodnie" for 14 days.
  static String _everyLabel(int days) {
    if (days == 1) return 'Codziennie';
    if (days % 7 != 0) return 'Co $days dni';
    final weeks = days ~/ 7;
    return weeks == 1
        ? 'Co tydzień'
        : 'Co $weeks ${plural(weeks, 'tydzień', 'tygodnie', 'tygodni')}';
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final open = useState(startsShown);
    // "Ukryj" was used: the veil slides back in.
    final hiddenAgain = useState(false);

    final sessions = <List<ProgressPhoto>>[];
    for (final photo in photos) {
      if (sessions.isNotEmpty &&
          sessions.last.first.date.isSameDay(photo.date)) {
        sessions.last.add(photo);
      } else {
        sessions.add([photo]);
      }
    }
    final count =
        '${photos.length} '
        '${plural(photos.length, 'zdjęcie', 'zdjęcia', 'zdjęć')} '
        'z ${sessions.length} sesji';
    final every = _everyLabel(everyDays);
    final compare = sessions.length > PhotosTimeline.visible;

    Future<void> show(ProgressPhoto photo) async {
      final remove = await showPhotoDialog(
        context,
        photoId: photo.id,
        title: 'Zdjęcie z ${formatShortDate(photo.date, locale)}',
      );
      if (remove) onRemove(photo.id);
    }

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardHead(
            icon: Icons.photo_camera_outlined,
            title: 'Zdjęcia sylwetki',
            note: sessions.isEmpty
                ? every
                : '$every · ostatnie '
                      '${formatShortDate(sessions.last.first.date, locale)}',
          ),
          if (sessions.isEmpty)
            const CardEmptyNote(
              'Po pierwszych zdjęciach pojawi się tu galeria.',
            )
          else
            Padding(
              padding: const EdgeInsets.only(top: 14),
              // The card glides to the gallery's height.
              child: AnimatedSize(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 440),
                curve: const Cubic(0.32, 0.72, 0, 1),
                alignment: Alignment.topCenter,
                child: !open.value
                    ? PhotosVeil(
                        note: count,
                        entering: hiddenAgain.value,
                        onOpened: () => open.value = true,
                      )
                    : SwapIn(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _GalleryBar(
                              count: count,
                              onHidden: () {
                                open.value = false;
                                hiddenAgain.value = true;
                              },
                            ),
                            const SizedBox(height: 12),
                            if (compare) ...[
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 12,
                                children: [
                                  for (final (side, title, session) in [
                                    (0, 'Start', sessions.first),
                                    (1, 'Teraz', sessions.last),
                                  ])
                                    Expanded(
                                      child: _ComparedSession(
                                        title: title,
                                        photos: session,
                                        planStartDate: planStartDate,
                                        locale: locale,
                                        firstTurn: side * 2,
                                        onPhotoTap: show,
                                      ),
                                    ),
                                ],
                              ),
                              const Padding(
                                padding: EdgeInsets.only(top: 18, bottom: 8),
                                child: Text(
                                  'Wszystkie sesje',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.inkMuted,
                                  ),
                                ),
                              ),
                            ],
                            LayoutBuilder(
                              builder: (context, constraints) => PhotosTimeline(
                                width: constraints.maxWidth,
                                sessions: sessions,
                                planStartDate: planStartDate,
                                locale: locale,
                                firstTurn: compare ? 4 : 0,
                                onPhotoTap: show,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ),
        ],
      ),
    );
  }
}

/// How many photos the gallery holds, and the way to hide them again.
class _GalleryBar extends StatelessWidget {
  const _GalleryBar({required this.count, required this.onHidden});

  final String count;
  final VoidCallback onHidden;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        count,
        style: const TextStyle(fontSize: 12, color: AppColors.inkMuted),
      ),
      Semantics(
        button: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onHidden,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xB3FFFFFF),
              borderRadius: const BorderRadius.all(Radius.circular(999)),
              border: Border.all(color: const Color(0x1A292B26)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 5,
              children: [
                Icon(
                  Icons.visibility_off_outlined,
                  size: 13,
                  color: AppColors.inkMuted,
                ),
                Text(
                  'Ukryj',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.inkMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}

/// A session in the comparison: "Start" or "Teraz" over its day and week,
/// then its photos two in a row.
class _ComparedSession extends StatelessWidget {
  const _ComparedSession({
    required this.title,
    required this.photos,
    required this.planStartDate,
    required this.locale,
    required this.firstTurn,
    required this.onPhotoTap,
  });

  final String title;
  final List<ProgressPhoto> photos;
  final DateTime? planStartDate;
  final String locale;
  final int firstTurn;
  final ValueChanged<ProgressPhoto> onPhotoTap;

  static const _gap = 6.0;

  @override
  Widget build(BuildContext context) {
    final day = formatShortDate(photos.first.date, locale);
    final week = planWeekLabel(photos.first.date, planStartDate);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            height: 1.25,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
        ),
        Text(
          week == null ? day : '$day · $week',
          style: PhotosTimeline.noteStyle,
        ),
        const SizedBox(height: 7),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = math.max(
              0,
              ((constraints.maxWidth - _gap) / 2).floorToDouble(),
            );
            return Wrap(
              spacing: _gap,
              runSpacing: _gap,
              children: [
                for (final (index, photo) in photos.indexed)
                  SizedBox(
                    width: width.toDouble(),
                    child: PhotoPicture(
                      key: ValueKey(photo.id),
                      photoId: photo.id,
                      label: '$title: zdjęcie ${index + 1} z $day',
                      turn: firstTurn + index,
                      onTap: () => onPhotoTap(photo),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
