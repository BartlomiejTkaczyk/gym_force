import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/profile/domain/entities/user_profile.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/glass_card.dart';
import 'package:material_ui/material_ui.dart';

/// The card at the top of Profile: the user's initials and name.
///
/// Without a [profile] the name stays empty: while the profile is being read,
/// the circle is empty too; when it is [missing], the circle shows a person.
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.profile, this.missing = false});

  final UserProfile? profile;

  /// Whether there is no profile to show: it does not exist or could not be
  /// read.
  final bool missing;

  @override
  Widget build(BuildContext context) {
    final profile = this.profile;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        child: Row(
          spacing: 12,
          children: [
            ExcludeSemantics(
              child: Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.sageLight,
                  shape: BoxShape.circle,
                ),
                child: profile != null
                    ? Text(
                        profile.initials,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.sageInk,
                        ),
                      )
                    : missing
                    ? const Icon(
                        Icons.person_outline,
                        size: 26,
                        color: AppColors.sageInk,
                      )
                    : null,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile?.firstName ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.4,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    context.l10n.settingProfileSubtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
