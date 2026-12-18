import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/kpi_settings/kpi_settings_layout.dart';
import 'package:gym_force/features/setting/presentation/view_models/kpi_settings_view_model.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The KPI settings, opened from Profile. Each change is stored at once.
///
/// [onBack] leaves the screen.
class KpiSettingsScreen extends ConsumerWidget {
  const KpiSettingsScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(kpiSettingsViewModelProvider);
    final viewModel = ref.read(kpiSettingsViewModelProvider.notifier);

    // The change is already on screen; only a failure needs a word.
    Future<void> store(KpiSettingsChange change) async {
      if (await viewModel.change(change) is! Err<void> || !context.mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.commonChangeSaveFailed)),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.mist,
      body: KpiSettingsLayout(
        // Settings that were read once stay on screen if reading them again
        // fails.
        settings: settings.value,
        failed: settings.hasError && !settings.hasValue,
        today: ref.watch(todayProvider),
        onChanged: store,
        onRetry: () => ref.invalidate(kpiSettingsViewModelProvider),
        onBack: onBack,
      ),
    );
  }
}
