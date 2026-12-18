import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/supplement_look/supplement_look_layout.dart';
import 'package:gym_force/features/setting/presentation/view_models/supplements_view_model.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Opens the choice of how the supplement with [supplementId] looks. Each
/// tap is stored at once; "Gotowe" or a tap outside closes it.
Future<void> showSupplementLookDialog(
  BuildContext context, {
  required String supplementId,
}) => showGeneralDialog<void>(
  context: context,
  barrierDismissible: true,
  barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
  barrierColor: const Color(0x4030332C),
  transitionDuration: const Duration(milliseconds: 250),
  pageBuilder: (context, animation, secondaryAnimation) =>
      _SupplementLookDialog(supplementId: supplementId, animation: animation),
  // The dialog animates its parts itself.
  transitionBuilder: (context, animation, secondaryAnimation, child) => child,
);

class _SupplementLookDialog extends ConsumerWidget {
  const _SupplementLookDialog({
    required this.supplementId,
    required this.animation,
  });

  final String supplementId;
  final Animation<double> animation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final supplement = ref
        .watch(supplementsViewModelProvider)
        .value
        ?.where((supplement) => supplement.id == supplementId)
        .firstOrNull;
    final viewModel = ref.read(supplementsViewModelProvider.notifier);
    final eased = animation.drive(
      CurveTween(curve: const Cubic(0.32, 0.72, 0, 1)),
    );

    // The change is already on screen; only a failure needs a word.
    Future<void> store(Future<Result<void>> change) async {
      if (await change is! Err<void> || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.commonChangeSaveFailed)),
      );
    }

    return Stack(
      children: [
        // The screen behind, blurred; a tap there closes the dialog.
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Navigator.pop(context),
            child: FadeTransition(
              opacity: animation,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                child: const SizedBox.expand(),
              ),
            ),
          ),
        ),
        if (supplement != null)
          Center(
            child: FadeTransition(
              opacity: eased,
              child: ScaleTransition(
                scale: eased.drive(Tween(begin: 0.94, end: 1)),
                child: SupplementLookLayout(
                  supplement: supplement,
                  onShapeChanged: (shape) =>
                      store(viewModel.changeShape(supplementId, shape)),
                  onColorChanged: (color) =>
                      store(viewModel.changeColor(supplementId, color)),
                  onDone: () => Navigator.pop(context),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
