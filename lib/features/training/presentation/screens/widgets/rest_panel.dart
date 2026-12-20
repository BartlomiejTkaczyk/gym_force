import 'package:gym_force/features/training/domain/entities/training_session.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/step_panel.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/duration_format.dart';
import 'package:gym_force/shared/ui/formatters/emphasized_spans.dart';
import 'package:material_ui/material_ui.dart';

/// A rest after a set: the time left, also as a shrinking line, − and +
/// to change it, "Pomiń" to end it now.
class RestPanel extends StatelessWidget {
  const RestPanel({
    super.key,
    required this.rest,
    required this.now,
    required this.nextNumber,
    required this.onChanged,
    required this.onSkipped,
  });

  final SetRest rest;

  /// The moment the screen shows.
  final DateTime now;

  /// The number of the set after the rest.
  final int nextNumber;

  /// Called with the seconds to add, or to take away when below zero.
  final ValueChanged<int> onChanged;
  final VoidCallback onSkipped;

  /// The seconds − and + take away and add.
  static const step = 15;

  static const _buttonShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(16)),
  );

  @override
  Widget build(BuildContext context) {
    final left = Duration(
      seconds: (rest.endsAt.difference(now).inMilliseconds / 1000).ceil(),
    );
    final total = rest.length.inMilliseconds / 1000;
    final heading = context.l10n.trainingRestTitle;
    final share = total <= 0 ? 0.0 : (left.inSeconds / total).clamp(0.0, 1.0);

    return StepPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: 6,
            children: [
              const Icon(
                Icons.timer_outlined,
                size: 16,
                color: AppColors.inkMuted,
              ),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: emphasizedSpans(
                      context.l10n.trainingRestBeforeSet(heading, nextNumber),
                      heading,
                      const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.inkMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Semantics(
            liveRegion: true,
            label: context.l10n.trainingRestTimeLeft(
              formatTimer(left.inSeconds, context.l10n.localeName),
            ),
            excludeSemantics: true,
            child: Text(
              formatTimer(left.inSeconds, context.l10n.localeName),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 44,
                height: 1.1,
                fontWeight: FontWeight.w600,
                letterSpacing: -1,
                color: AppColors.ink,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
          ),
          const SizedBox(height: 10),
          ExcludeSemantics(
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(2)),
              child: Container(
                height: 4,
                color: const Color(0x1A292B26),
                alignment: Alignment.centerLeft,
                child: TweenAnimationBuilder(
                  tween: Tween<double>(end: share),
                  duration: const Duration(milliseconds: 300),
                  builder: (context, share, _) => FractionallySizedBox(
                    widthFactor: share,
                    child: const DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.brand600,
                        borderRadius: BorderRadius.all(Radius.circular(2)),
                      ),
                      child: SizedBox.expand(),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            spacing: 8,
            children: [
              _ChangeButton(
                text: '−$step',
                label: context.l10n.trainingRestShorten(step),
                onTap: () => onChanged(-step),
              ),
              Expanded(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: FilledButton.icon(
                    onPressed: onSkipped,
                    icon: const Icon(Icons.skip_next_rounded, size: 20),
                    label: Text(context.l10n.trainingRestSkip),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.night900,
                      foregroundColor: const Color(0xFFFFFFFF),
                      shape: _buttonShape,
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              _ChangeButton(
                text: '+$step',
                label: context.l10n.trainingRestExtend(step),
                onTap: () => onChanged(step),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A light square button with a short [text], read out as [label].
class _ChangeButton extends StatelessWidget {
  const _ChangeButton({
    required this.text,
    required this.label,
    required this.onTap,
  });

  final String text;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    excludeSemantics: true,
    child: SizedBox(
      width: 64,
      height: 48,
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFFFFFFFF),
          foregroundColor: AppColors.ink,
          padding: EdgeInsets.zero,
          shape: RestPanel._buttonShape.copyWith(
            side: const BorderSide(color: Color(0x1A292B26)),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        child: Text(text),
      ),
    ),
  );
}
