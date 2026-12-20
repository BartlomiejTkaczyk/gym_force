import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/profile/domain/entities/user_profile.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The top of Home: a greeting by name and, on the right, the user's avatar.
///
/// Without a [profile] the greeting has no name: while the profile is being
/// read, the place for the name stays empty; when it is [missing], the
/// greeting stands alone and the avatar shows a person.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.profile,
    this.missing = false,
    required this.onProfileOpened,
  });

  final UserProfile? profile;

  /// Whether there is no profile to show: it does not exist or could not be
  /// read.
  final bool missing;

  /// Called when the avatar is tapped.
  final VoidCallback onProfileOpened;

  static const _greetingStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.72,
    color: AppColors.ink,
  );

  static const _nameStyle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.italic,
    letterSpacing: 0,
    color: AppColors.brand600,
  );

  @override
  Widget build(BuildContext context) {
    final profile = this.profile;
    final hasName = profile != null || !missing;

    return Row(
      spacing: 12,
      children: [
        Expanded(
          child: Text.rich(
            TextSpan(
              text: hasName
                  ? '${context.l10n.homeGreeting}, '
                  : context.l10n.homeGreeting,
              children: [
                if (profile != null)
                  TextSpan(text: profile.firstName, style: _nameStyle),
              ],
            ),
            style: _greetingStyle,
            // As tall as with the name, so the screen does not jump when the
            // name comes.
            strutStyle: const StrutStyle(
              fontSize: 30,
              height: 1.25,
              forceStrutHeight: true,
            ),
          ),
        ),
        _Avatar(
          initials: profile?.initials,
          missing: missing,
          onTap: onProfileOpened,
        ),
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({
    required this.initials,
    required this.missing,
    required this.onTap,
  });

  /// Null while the profile is being read or when it is missing.
  final String? initials;
  final bool missing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final initials = this.initials;

    return Semantics(
      label: context.l10n.homeProfileButton,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.sageLight,
            boxShadow: [
              // A ring around the avatar.
              BoxShadow(color: Color(0x3348604A), spreadRadius: 2),
              BoxShadow(
                color: Color(0x1A343828),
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
                      color: AppColors.sageInk,
                    ),
                  )
                : missing
                ? const Icon(
                    Icons.person_outline,
                    size: 22,
                    color: AppColors.sageInk,
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
