import 'dart:math' as math;

import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/open_link.dart';
import 'package:material_ui/material_ui.dart';

/// The demo on a wide screen, such as a laptop's: the app in a phone, laid
/// out as on a phone, with a few words about it beside. On a narrow or low
/// screen, such as a phone's, the app fills the screen as in any build.
class DemoFrame extends StatelessWidget {
  const DemoFrame({super.key, required this.child});

  final Widget child;

  /// The screen of the phone: an iPhone's in logical pixels. A lower window
  /// makes it lower.
  static const phoneScreen = Size(390, 844);

  /// The dark edge around the phone's screen.
  static const bezel = 10.0;

  /// The space between the phone and the edge of the window.
  static const margin = 24.0;

  /// The smallest window that gets the phone.
  static const _smallestFramed = Size(600, 600);

  /// The narrowest window with the words beside the phone.
  static const _narrowestWithAbout = 940.0;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final window = media.size;
    if (window.width < _smallestFramed.width ||
        window.height < _smallestFramed.height) {
      return child;
    }

    final screen = Size(
      phoneScreen.width,
      math.min(phoneScreen.height, window.height - 2 * (margin + bezel)),
    );
    final phone = DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.night900,
        borderRadius: BorderRadius.circular(48),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33292B26),
            blurRadius: 40,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(bezel),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(48 - bezel),
          child: SizedBox.fromSize(
            size: screen,
            // The app sees the phone's screen, not the window.
            child: MediaQuery(
              data: media.copyWith(
                size: screen,
                padding: EdgeInsets.zero,
                viewPadding: EdgeInsets.zero,
                viewInsets: EdgeInsets.zero,
              ),
              child: child,
            ),
          ),
        ),
      ),
    );

    return ColoredBox(
      color: AppColors.brand100,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (window.width >= _narrowestWithAbout) ...[
              const SizedBox(width: 340, child: _About()),
              const SizedBox(width: 72),
            ],
            phone,
          ],
        ),
      ),
    );
  }
}

/// What the app is, that this is a demo, and the way to the code.
class _About extends StatelessWidget {
  const _About();

  static const _repositoryUrl =
      'https://github.com/BartlomiejTkaczyk/gym_force';

  @override
  Widget build(BuildContext context) => const Material(
    // Gives the text its style: the frame lies outside the app's screens.
    type: MaterialType.transparency,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Gym Force',
          style: TextStyle(
            fontSize: 40,
            height: 1.2,
            fontWeight: FontWeight.w700,
            letterSpacing: -1,
            color: AppColors.ink,
          ),
        ),
        SizedBox(height: 16),
        Text(
          'Aplikacja na telefon, która pomaga osiągać wyniki na siłowni. '
          'Dzień po dniu prowadzi trening, sen, jedzenie i pomiary ciała.',
          style: TextStyle(fontSize: 17, height: 1.45, color: AppColors.ink),
        ),
        SizedBox(height: 12),
        Text(
          'To wersja demo z przykładowymi danymi. Wszystko, co zmienisz, '
          'zostaje tylko w tej przeglądarce.',
          style: TextStyle(
            fontSize: 15,
            height: 1.45,
            color: AppColors.inkMuted,
          ),
        ),
        SizedBox(height: 24),
        _Link(label: 'Kod na GitHubie', url: _repositoryUrl),
      ],
    ),
  );
}

/// [label] that opens [url] in a new tab.
class _Link extends StatelessWidget {
  const _Link({required this.label, required this.url});

  final String label;
  final String url;

  @override
  Widget build(BuildContext context) => Semantics(
    link: true,
    child: MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => openLink(url),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.brand600,
              ),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.arrow_forward,
              size: 18,
              color: AppColors.brand600,
            ),
          ],
        ),
      ),
    ),
  );
}
