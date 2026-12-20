import 'package:gym_force/features/setting/domain/entities/training_plan.dart';
import 'package:gym_force/features/setting/presentation/screens/widgets/language_group.dart';
import 'package:gym_force/features/setting/presentation/screens/widgets/profile_card.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';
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
/// training plans, the account and the language of the app.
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
    required this.language,
    required this.onLanguageChosen,
    required this.onBack,
    this.onTitleTapped,
    this.onDeveloperOpened,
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

  /// The user's choice of the language of the app.
  final LanguageChoice language;
  final ValueChanged<LanguageChoice> onLanguageChosen;
  final VoidCallback onBack;

  /// Called on each tap on the title "Profile".
  final VoidCallback? onTitleTapped;

  /// Opens the developer's screen; without it, with developer mode off,
  /// there is no "Developer" row.
  final VoidCallback? onDeveloperOpened;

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
              ScreenHeader(
                title: context.l10n.settingProfileTitle,
                onBack: onBack,
                onTitleTap: onTitleTapped,
              ),
              ProfileCard(profile: profile, missing: profileMissing),
              if (profile case final profile?)
                SettingsGroup(
                  note: context.l10n.settingProfileStartNote(
                    context.l10n.homePebbleNothingToDo,
                  ),
                  children: [
                    SettingsRow(
                      label: context.l10n.settingProfileStartDate,
                      child: DateField(
                        label: context.l10n.settingProfileStartDate,
                        date: profile.startDate,
                        firstDate: DateTime(2000),
                        lastDate: today,
                        onChanged: onStartDateChanged,
                      ),
                    ),
                  ],
                ),
              SettingsGroup(
                title: context.l10n.settingProfileGoalsTitle,
                note: context.l10n.settingProfileGoalsNote,
                children: [
                  LinkRow(
                    icon: const RowIcon(
                      icon: Icons.bedtime_outlined,
                      background: AppColors.brand100,
                      foreground: AppColors.brand700,
                    ),
                    label: context.l10n.sleepAreaName,
                    value: sleepSummary,
                    onTap: onSleepSettingsOpened,
                  ),
                  LinkRow(
                    icon: const RowIcon(
                      icon: Icons.restaurant,
                      background: Color(0xFFF0DFB1),
                      foreground: Color(0xFF664D18),
                    ),
                    label: context.l10n.foodAreaName,
                    value: foodSummary,
                    onTap: onFoodSettingsOpened,
                  ),
                  LinkRow(
                    icon: const RowIcon(
                      icon: Icons.fitness_center,
                      background: AppColors.night900,
                      foreground: Color(0xFFFFFFFF),
                    ),
                    label: context.l10n.trainingAreaName,
                    value: trainingSummary,
                    onTap: onTrainingSettingsOpened,
                  ),
                  LinkRow(
                    icon: const RowIcon(
                      icon: Icons.speed,
                      background: Color(0xFFC8DCD5),
                      foreground: Color(0xFF2E5148),
                    ),
                    label: context.l10n.kpiAreaName,
                    value: kpiSummary,
                    onTap: onKpiSettingsOpened,
                  ),
                ],
              ),
              SettingsGroup(
                title: context.l10n.settingTrainingPlansTitle,
                note: context.l10n.settingTrainingPlansNote,
                children: [
                  for (final id in TrainingPlanId.values)
                    LinkRow(
                      icon: RowIcon(
                        letter: id.letter,
                        background: AppColors.night900,
                        foreground: const Color(0xFFFFFFFF),
                      ),
                      label: context.l10n.commonTrainingPlanName(id.letter),
                      value: planSummaries[id],
                      onTap: () => onPlanOpened(id),
                    ),
                  LinkRow(
                    icon: const RowIcon(
                      icon: Icons.file_open_outlined,
                      background: AppColors.mist,
                      foreground: AppColors.ink,
                    ),
                    label: context.l10n.settingImportPlans,
                    value: context.l10n.settingImportPlansNote,
                    onTap: onPlansImported,
                  ),
                ],
              ),
              if (accountShown)
                SettingsGroup(
                  title: context.l10n.settingAccountTitle,
                  note: context.l10n.settingAccountNote,
                  children: [
                    LinkRow(
                      icon: const RowIcon(
                        icon: Icons.cloud_outlined,
                        background: AppColors.sageLight,
                        foreground: AppColors.sageInk,
                      ),
                      label: accountEmail == null
                          ? context.l10n.settingAccountSignInRow
                          : context.l10n.settingAccountTitle,
                      value:
                          accountEmail ?? context.l10n.settingAccountSignedOut,
                      onTap: onAccountOpened,
                    ),
                  ],
                ),
              LanguageGroup(choice: language, onChosen: onLanguageChosen),
              if (onDeveloperOpened case final onDeveloperOpened?)
                SettingsGroup(
                  title: context.l10n.settingDeveloperTitle,
                  children: [
                    LinkRow(
                      icon: const RowIcon(
                        icon: Icons.code,
                        background: AppColors.night900,
                        foreground: Color(0xFFFFFFFF),
                      ),
                      label: context.l10n.settingDeveloperRow,
                      value: context.l10n.settingDeveloperRowValue,
                      onTap: onDeveloperOpened,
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
