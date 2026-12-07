import 'package:health_force_mockup/shared/profile/domain/entities/user_profile.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The top of Home: the user's avatar and a greeting by name.
///
/// Without a [profile] the greeting has no name: while the profile is being
/// read, the place for the name stays empty; when it [failed], the greeting
/// stands alone and the avatar shows a person.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.profile, this.failed = false});

  final UserProfile? profile;

  /// Whether the profile could not be read.
  final bool failed;

  static const _greetingStyle = TextStyle(
    fontSize: 40,
    height: 1.02,
    fontWeight: FontWeight.w700,
    letterSpacing: -1.4,
    color: AppColors.ink,
  );

  static const _nameStyle = TextStyle(
    fontSize: 54,
    height: 1.02,
    fontStyle: FontStyle.italic,
    color: AppColors.brand600,
  );

  @override
  Widget build(BuildContext context) {
    final profile = this.profile;
    final hasName = profile != null || !failed;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: _Avatar(initials: profile?.initials, failed: failed),
        ),
        const SizedBox(height: 24),
        Text(hasName ? 'Dzień dobry,' : 'Dzień dobry', style: _greetingStyle),
        // While the profile is being read, an empty line keeps the place, so
        // the screen does not jump when the name comes.
        if (hasName) Text(profile?.firstName ?? '', style: _nameStyle),
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.initials, required this.failed});

  /// Null while the profile is being read or when it failed.
  final String? initials;
  final bool failed;

  @override
  Widget build(BuildContext context) {
    final initials = this.initials;

    return Semantics(
      label: 'Twój profil',
      child: Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.brand300, AppColors.brand600],
          ),
          boxShadow: [
            // A light ring around the avatar.
            BoxShadow(color: Color(0xCCFFFFFF), spreadRadius: 2),
            BoxShadow(
              color: Color(0x38232864),
              offset: Offset(0, 12),
              blurRadius: 32,
              spreadRadius: -14,
            ),
          ],
        ),
        child: ExcludeSemantics(
          child: initials != null
              ? Text(
                  initials,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFFFFFF),
                  ),
                )
              : failed
              ? const Icon(
                  Icons.person_outline,
                  size: 22,
                  color: Color(0xFFFFFFFF),
                )
              : null,
        ),
      ),
    );
  }
}
