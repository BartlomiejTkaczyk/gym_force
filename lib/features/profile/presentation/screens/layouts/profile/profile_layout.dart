import 'package:health_force_mockup/features/profile/presentation/screens/widgets/profile_card.dart';
import 'package:health_force_mockup/shared/profile/domain/entities/user_profile.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/app_background.dart';
import 'package:health_force_mockup/shared/ui/screen_header.dart';
import 'package:health_force_mockup/shared/ui/settings/link_row.dart';
import 'package:health_force_mockup/shared/ui/settings/settings_group.dart';
import 'package:material_ui/material_ui.dart';

/// A Profile row's way to a settings screen: the current settings in one
/// line and the action that opens the screen.
typedef ProfileLink = ({Widget summary, VoidCallback onOpened});

/// The composition of Profile: the card with the user's name, the settings of
/// each Area and the training plans.
///
/// A row without its [ProfileLink] has no settings screen yet: it shows no
/// value and opens nothing.
class ProfileLayout extends StatelessWidget {
  const ProfileLayout({
    super.key,
    required this.profile,
    this.profileMissing = false,
    this.sleepSettings,
    this.foodSettings,
    required this.onBack,
  });

  /// Null while the profile is being read or when there is none.
  final UserProfile? profile;
  final bool profileMissing;
  final ProfileLink? sleepSettings;
  final ProfileLink? foodSettings;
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
                    value: sleepSettings?.summary,
                    onTap: sleepSettings?.onOpened,
                  ),
                  LinkRow(
                    icon: const RowIcon(
                      icon: Icons.restaurant,
                      background: Color(0xFFF6CDA4),
                      foreground: Color(0xFF67351A),
                    ),
                    label: 'Jedzenie',
                    value: foodSettings?.summary,
                    onTap: foodSettings?.onOpened,
                  ),
                  const LinkRow(
                    icon: RowIcon(
                      icon: Icons.fitness_center,
                      background: AppColors.night900,
                      foreground: Color(0xFFFFFFFF),
                    ),
                    label: 'Trening',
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
              const SettingsGroup(
                title: 'Plany treningowe',
                note: 'Ćwiczenia, serie, powtórzenia, opisy i filmy.',
                children: [
                  LinkRow(
                    icon: RowIcon(
                      letter: 'A',
                      background: AppColors.night900,
                      foreground: Color(0xFFFFFFFF),
                    ),
                    label: 'Trening A',
                  ),
                  LinkRow(
                    icon: RowIcon(
                      letter: 'B',
                      background: AppColors.night900,
                      foreground: Color(0xFFFFFFFF),
                    ),
                    label: 'Trening B',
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
