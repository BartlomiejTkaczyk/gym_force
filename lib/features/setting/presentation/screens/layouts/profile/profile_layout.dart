import 'package:health_force_mockup/features/setting/domain/entities/training_plan.dart';
import 'package:health_force_mockup/features/setting/presentation/screens/widgets/profile_card.dart';
import 'package:health_force_mockup/shared/profile/domain/entities/user_profile.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/app_background.dart';
import 'package:health_force_mockup/shared/ui/screen_header.dart';
import 'package:health_force_mockup/shared/ui/settings/date_field.dart';
import 'package:health_force_mockup/shared/ui/settings/link_row.dart';
import 'package:health_force_mockup/shared/ui/settings/settings_group.dart';
import 'package:health_force_mockup/shared/ui/settings/settings_row.dart';
import 'package:material_ui/material_ui.dart';

/// The composition of Profile: the card with the user's name, the day the
/// user started working on themselves, the settings of each Area and the
/// training plans.
///
/// A settings row shows its summary once the settings are read. The rows
/// whose screens do not exist yet show no value and open nothing.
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
    required this.planSummaries,
    required this.onSleepSettingsOpened,
    required this.onFoodSettingsOpened,
    required this.onTrainingSettingsOpened,
    required this.onPlanOpened,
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

  /// Each plan in one line; a plan not read yet has no line.
  final Map<TrainingPlanId, String?> planSummaries;
  final VoidCallback onSleepSettingsOpened;
  final VoidCallback onFoodSettingsOpened;
  final VoidCallback onTrainingSettingsOpened;
  final ValueChanged<TrainingPlanId> onPlanOpened;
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
                      background: Color(0xFFF6CDA4),
                      foreground: Color(0xFF67351A),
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
                  const LinkRow(
                    icon: RowIcon(
                      icon: Icons.speed,
                      background: Color(0xFFD8C8EA),
                      foreground: Color(0xFF59406D),
                    ),
                    label: 'KPI',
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
                ],
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
