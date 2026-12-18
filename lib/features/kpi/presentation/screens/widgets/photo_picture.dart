import 'package:gym_force/features/kpi/presentation/providers/progress_photo_image_provider.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/app_dialog.dart';
import 'package:gym_force/shared/ui/cover_sized_memory_image.dart';
import 'package:gym_force/shared/ui/remove_dialog.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// A body photo in a gallery: a tall rounded picture that comes into
/// focus, like a print developing. It reads its picture when it is shown
/// and decodes it to the size shown.
class PhotoPicture extends ConsumerWidget {
  const PhotoPicture({
    super.key,
    required this.photoId,
    required this.label,
    this.turn = 0,
    this.onTap,
  });

  final String photoId;

  /// Says what the photo is for screen readers, e.g. "Zdjęcie 1 z 16 paź".
  final String label;

  /// Its place in the order the photos come into focus.
  final int turn;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final image = ref.watch(progressPhotoImageProvider(photoId)).value;
    const appear = 420;
    final wait = turn.clamp(0, 12) * 70;

    return Semantics(
      image: true,
      button: onTap != null,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AspectRatio(
          aspectRatio: 3 / 4,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(14)),
              boxShadow: [
                BoxShadow(
                  color: Color(0x8C343828),
                  offset: Offset(0, 10),
                  blurRadius: 18,
                  spreadRadius: -14,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(14)),
              child: DecoratedBox(
                position: DecorationPosition.foreground,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(14)),
                  border: Border.all(color: const Color(0x14292B26)),
                ),
                child: ColoredBox(
                  color: const Color(0x0D292B26),
                  child: image == null
                      ? null
                      : TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: 1),
                          duration: Duration(milliseconds: wait + appear),
                          curve: Interval(
                            wait / (wait + appear),
                            1,
                            curve: Curves.easeOut,
                          ),
                          builder: (context, shown, child) =>
                              Opacity(opacity: shown, child: child),
                          // Decoded to the size shown, not to the size
                          // stored.
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              if (constraints.biggest.isEmpty) {
                                return const SizedBox.shrink();
                              }
                              final ratio = MediaQuery.devicePixelRatioOf(
                                context,
                              );
                              return Image(
                                image: CoverSizedMemoryImage(
                                  image,
                                  width: (constraints.maxWidth * ratio).ceil(),
                                  height: (constraints.maxHeight * ratio)
                                      .ceil(),
                                ),
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                                gaplessPlayback: true,
                                excludeFromSemantics: true,
                              );
                            },
                          ),
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shows the body photo [photoId] large, with a way to remove it. Completes
/// with true when the user chose to remove it and confirmed.
Future<bool> showPhotoDialog(
  BuildContext context, {
  required String photoId,
  required String title,
}) async {
  final remove = await showAppDialog<bool>(
    context,
    builder: (context) => _PhotoDialog(photoId: photoId, title: title),
  );
  if (remove != true || !context.mounted) return false;
  return showRemoveDialog(
    context,
    title: context.l10n.kpiPhotosDeleteTitle,
    message: context.l10n.kpiPhotosDeleteMessage,
  );
}

class _PhotoDialog extends ConsumerWidget {
  const _PhotoDialog({required this.photoId, required this.title});

  final String photoId;
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final image = ref.watch(progressPhotoImageProvider(photoId)).value;

    return AppDialog(
      title: title,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(16)),
            child: AspectRatio(
              aspectRatio: 3 / 4,
              child: ColoredBox(
                color: const Color(0x0D292B26),
                child: image == null
                    ? null
                    : Image.memory(
                        image,
                        fit: BoxFit.contain,
                        excludeFromSemantics: true,
                      ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: _RemoveButton(
                  onTap: () => Navigator.of(context).pop(true),
                ),
              ),
              Expanded(
                child: AppDialogButton(
                  label: context.l10n.commonClose,
                  primary: true,
                  onTap: () => Navigator.of(context).pop(false),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RemoveButton extends StatelessWidget {
  const _RemoveButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF),
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          border: Border.all(color: const Color(0x1A292B26)),
        ),
        child: Text(
          context.l10n.commonRemove,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: AppColors.dangerInk,
          ),
        ),
      ),
    ),
  );
}
