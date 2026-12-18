import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// "Jak wykonać": the steps of an exercise, numbered, shown on a tap.
class HowTo extends HookWidget {
  const HowTo({super.key, required this.steps});

  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    final open = useState(false);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final duration = reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 300);

    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0x1A292B26))),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              button: true,
              expanded: open.value,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => open.value = !open.value,
                child: SizedBox(
                  height: 40,
                  child: Row(
                    spacing: 6,
                    children: [
                      const Icon(
                        Icons.menu_book_outlined,
                        size: 16,
                        color: AppColors.inkMuted,
                      ),
                      Expanded(
                        child: Text(
                          context.l10n.commonExerciseInstructions,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      AnimatedRotation(
                        turns: open.value ? 0.5 : 0,
                        duration: duration,
                        child: const Icon(
                          Icons.expand_more,
                          size: 20,
                          color: AppColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            AnimatedSize(
              duration: duration,
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: open.value
                  ? Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 8,
                        children: [
                          for (final (index, step) in steps.indexed)
                            _Step(number: index + 1, text: step),
                        ],
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 10,
    children: [
      Container(
        width: 20,
        height: 20,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: Color(0x12292B26),
          shape: BoxShape.circle,
        ),
        child: Text(
          '$number',
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppColors.inkMuted,
          ),
        ),
      ),
      Expanded(
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 13.5,
            height: 1.35,
            color: AppColors.ink,
          ),
        ),
      ),
    ],
  );
}
