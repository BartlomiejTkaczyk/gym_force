import 'package:health_force_mockup/features/training/presentation/providers/session_photo_image_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The picture of the photo [photoId], filling its place. [placeholder]
/// stands in until it is read, and for no photo or no picture.
class SessionPhotoImage extends ConsumerWidget {
  const SessionPhotoImage({
    super.key,
    required this.photoId,
    required this.width,
    required this.placeholder,
  });

  /// Null for no photo.
  final String? photoId;

  /// About how wide it is shown, so the picture is not decoded larger.
  final double width;
  final Widget placeholder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photoId = this.photoId;
    if (photoId == null) return placeholder;

    return switch (ref.watch(sessionPhotoImageProvider(photoId))) {
      AsyncData(value: final image?) => Image.memory(
        image,
        fit: BoxFit.cover,
        cacheWidth: (width * MediaQuery.devicePixelRatioOf(context)).round(),
        gaplessPlayback: true,
        excludeFromSemantics: true,
      ),
      _ => placeholder,
    };
  }
}
