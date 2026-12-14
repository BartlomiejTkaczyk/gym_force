import 'package:gym_force/features/setting/domain/entities/training_plan.dart';
import 'package:gym_force/features/setting/presentation/screens/widgets/profile_card.dart';
import 'package:gym_force/shared/profile/domain/entities/user_profile.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/app_background.dart';
import 'package:gym_force/shared/ui/screen_header.dart';
import 'package:gym_force/shared/ui/settings/date_field.dart';
import 'package:gym_force/shared/ui/settings/link_row.dart';
import 'package:gym_force/shared/ui/settings/settings_group.dart';
import 'package:gym_force/shared/ui/settings/settings_row.dart';
import 'package:material_ui/material_ui.dart';

/// The composition of Profile: the card with the user's name, the day the
/// user started working on themselves, the settings of each Area, the
/// training plans and the account.
///
/// A settings row shows its summary once the settings are read.
class ProfileLayout extends StatelessWidget {
  const ProfileLayout({
    super.key,
    required this.profile,
    this.profileMissing = false,
    required this.today,
    required this.onStartDateChanged,
    required this.sleepSummary,
    required this.foodSummary,
    required this.trainingSummary,
    required this.kpiSummary,
    required this.planSummaries,
    required this.onSleepSettingsOpened,
    required this.onFoodSettingsOpened,
    required this.onTrainingSettingsOpened,
    required this.onKpiSettingsOpened,
    required this.onPlanOpened,
    required this.onPlansImported,
    this.accountShown = false,
    this.accountEmail,
    this.onAccountOpened,
    required this.onBack,
  });

  /// Null while the profile is being read or when there is none.
  final UserProfile? profile;
  final bool profileMissing;

  /// The latest day the start can be set to.
  final DateTime today;
  final ValueChanged<DateTime> onStartDateChanged;

  /// The sleep settings in one line; null until they are read.
  final String? sleepSummary;

  /// The daily food goals in one line; null until they are read.
  final String? foodSummary;

  /// The training plan of the current week in one line; null until it is
  /// read.
  final String? trainingSummary;

  /// The KPI settings in one line; null until they are read.
  final String? kpiSummary;

  /// Each plan in one line; a plan not read yet has no line.
  final Map<TrainingPlanId, String?> planSummaries;
  final VoidCallback onSleepSettingsOpened;
  final VoidCallback onFoodSettingsOpened;
  final VoidCallback onTrainingSettingsOpened;
  final VoidCallback onKpiSettingsOpened;
  final ValueChanged<TrainingPlanId> onPlanOpened;

  /// Imports the plans from a file; null while an import is running.
  final VoidCallback? onPlansImported;

  /// Whether the app can sign in to an account. Without it nothing about
  /// the account shows.
  final bool accountShown;

  /// The address of the account signed in; null while signed out.
  final String? accountEmail;
  final VoidCallback? onAccountOpened;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      const AppBackground(),
      SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 4, bottom: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScreenHeader(title: 'Profil', onBack: onBack),
              ProfileCard(profile: profile, missing: profileMissing),
              if (profile case final profile?)
                SettingsGroup(
                  note:
                      'Dni przed tą datą nie są liczone: ich kropki pokazują '
                      '„Nic do zrobienia”.',
                  children: [
                    SettingsRow(
                      label: 'Pracuję nad sobą od',
                      child: DateField(
                        label: 'Pracuję nad sobą od',
                        date: profile.startDate,
                        firstDate: DateTime(2000),
                        lastDate: today,
                        onChanged: onStartDateChanged,
                      ),
                    ),
                  ],
                ),
              SettingsGroup(
                title: 'Cele i ustawienia',
                note: 'Zmiany od razu widać na ekranie Start i w treningu.',
                children: [
                  LinkRow(
                    icon: const RowIcon(
                      icon: Icons.bedtime_outlined,
                      background: AppColors.brand100,
                      foreground: AppColors.brand700,
                    ),
                    label: 'Sen',
                    value: sleepSummary,
                    onTap: onSleepSettingsOpened,
                  ),
                  LinkRow(
                    icon: const RowIcon(
                      icon: Icons.restaurant,
                      background: Color(0xFFF0DFB1),
                      foreground: Color(0xFF664D18),
                    ),
                    label: 'Jedzenie',
                    value: foodSummary,
                    onTap: onFoodSettingsOpened,
                  ),
                  LinkRow(
                    icon: const RowIcon(
                      icon: Icons.fitness_center,
                      background: AppColors.night900,
                      foreground: Color(0xFFFFFFFF),
                    ),
                    label: 'Trening',
                    value: trainingSummary,
                    onTap: onTrainingSettingsOpened,
                  ),
                  LinkRow(
                    icon: const RowIcon(
                      icon: Icons.speed,
                      background: Color(0xFFC8DCD5),
                      foreground: Color(0xFF2E5148),
                    ),
                    label: 'KPI',
                    value: kpiSummary,
                    onTap: onKpiSettingsOpened,
                  ),
                ],
              ),
              SettingsGroup(
                title: 'Plany treningowe',
                note: 'Ćwiczenia, serie, powtórzenia, opisy i filmy.',
                children: [
                  for (final id in TrainingPlanId.values)
                    LinkRow(
                      icon: RowIcon(
                        letter: id.letter,
                        background: AppColors.night900,
                        foreground: const Color(0xFFFFFFFF),
                      ),
                      label: id.planName,
                      value: planSummaries[id],
                      onTap: () => onPlanOpened(id),
                    ),
                  LinkRow(
                    icon: const RowIcon(
                      icon: Icons.file_open_outlined,
                      background: AppColors.mist,
                      foreground: AppColors.ink,
                    ),
                    label: 'Importuj z pliku',
                    value: 'Archiwum ZIP z planami A i B',
                    onTap: onPlansImported,
                  ),
                ],
              ),
              if (accountShown)
                SettingsGroup(
                  title: 'Konto',
                  note:
                      'Kopia danych na serwerze i te same dane na każdym '
                      'Twoim urządzeniu.',
                  children: [
                    LinkRow(
                      icon: const RowIcon(
                        icon: Icons.cloud_outlined,
                        background: AppColors.sageLight,
                        foreground: AppColors.sageInk,
                      ),
                      label: accountEmail == null ? 'Zaloguj się' : 'Konto',
                      value: accountEmail ?? 'Nie zalogowano',
                      onTap: onAccountOpened,
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    ],
  );
}
