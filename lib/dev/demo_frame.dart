import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/dev/demo_phone.dart';
import 'package:gym_force/shared/l10n/di/app_locale_provider.dart';
import 'package:gym_force/shared/l10n/di/chosen_language_provider.dart';
import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/open_link.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The demo on a wide screen, such as a laptop's: the app in a phone, laid
/// out as on that phone, with a few words about it and a choice of phones
/// beside. On a narrow or low screen, such as a phone's, the app fills the
/// screen as in any build.
class DemoFrame extends HookWidget {
  const DemoFrame({super.key, required this.child});

  final Widget child;

  /// The phone the demo starts with.
  static const firstPhone = DemoPhone.iPhone15;

  /// The least space between the phone and the edge of the window.
  static const margin = 24.0;

  /// The smallest window that gets the phone.
  static const _smallestFramed = Size(600, 600);

  /// The narrowest window with the words beside the phone.
  static const _narrowestWithAbout = 940.0;

  static const _aboutWidth = 340.0;
  static const _aboutGap = 72.0;

  @override
  Widget build(BuildContext context) {
    final phone = useState(firstPhone);
    // The app keeps its state, such as the open screen, when the phone or
    // the window changes.
    final appKey = useMemoized(GlobalKey.new);
    final app = KeyedSubtree(key: appKey, child: child);

    final window = MediaQuery.sizeOf(context);
    if (window.width < _smallestFramed.width ||
        window.height < _smallestFramed.height) {
      return app;
    }

    final withAbout = window.width >= _narrowestWithAbout;
    final room = Size(
      window.width - 2 * margin - (withAbout ? _aboutWidth + _aboutGap : 0),
      window.height - 2 * margin,
    );
    // Smaller as a whole when the window is too small, never larger.
    double scaleOf(DemoPhone option) => [
      1.0,
      room.width / option.body.width,
      room.height / option.body.height,
    ].reduce(math.min);
    final body = phone.value.body;
    final scale = scaleOf(phone.value);
    // As wide as the widest phone, so the words beside stay where they are
    // when another phone is chosen.
    final slotWidth = DemoPhone.values
        .map((option) => option.body.width * scaleOf(option))
        .reduce(math.max);

    return ColoredBox(
      color: AppColors.brand100,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (withAbout) ...[
              // Smaller as a whole in a window too low for all of it.
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: room.height),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(
                    width: _aboutWidth,
                    child: _About(
                      phone: phone.value,
                      onPhoneSelected: (selected) => phone.value = selected,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: _aboutGap),
            ],
            SizedBox(
              width: slotWidth,
              child: Center(
                child: SizedBox.fromSize(
                  size: body * scale,
                  child: FittedBox(
                    child: _Phone(phone: phone.value, child: app),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// [child] on the screen of [phone], at the phone's own size.
class _Phone extends StatelessWidget {
  const _Phone({required this.phone, required this.child});

  final DemoPhone phone;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final screen = phone.screen;
    final bezel = phone.bezel;
    final safeArea = phone.safeArea;

    return SizedBox.fromSize(
      size: phone.body,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.night900,
          borderRadius: BorderRadius.circular(phone.bodyRadius),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33292B26),
              blurRadius: 40,
              offset: Offset(0, 16),
            ),
          ],
        ),
        child: Stack(
          children: [
            // First, so it stays the same element whatever the phone.
            Positioned(
              left: bezel.left,
              top: bezel.top,
              width: screen.width,
              height: screen.height,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(phone.screenRadius),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // A container of its own: the app's routes hide from
                    // screen readers what was painted before them in their
                    // container, which would otherwise be the words beside.
                    Semantics(
                      container: true,
                      // The app sees the phone's screen, not the window.
                      child: MediaQuery(
                        data: MediaQuery.of(context).copyWith(
                          size: screen,
                          padding: safeArea,
                          viewPadding: safeArea,
                          viewInsets: EdgeInsets.zero,
                        ),
                        child: child,
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: 0,
                      right: 0,
                      height: safeArea.top,
                      // Decoration: no screen reader needs a made-up clock.
                      child: IgnorePointer(
                        child: ExcludeSemantics(
                          child: _StatusBar(phone: phone),
                        ),
                      ),
                    ),
                    if (phone.front == DemoPhoneFront.island)
                      Positioned(
                        top: 11,
                        left: (screen.width - 126) / 2,
                        width: 126,
                        height: 37,
                        child: const _Black(radius: 18.5),
                      ),
                    if (phone.front == DemoPhoneFront.punchHole)
                      Positioned(
                        top: (safeArea.top - 12) / 2,
                        left: (screen.width - 12) / 2,
                        width: 12,
                        height: 12,
                        child: const _Black(radius: 6),
                      ),
                    if (safeArea.bottom > 0)
                      Positioned(
                        bottom: 8,
                        left: (screen.width - _gestureBarWidth) / 2,
                        width: _gestureBarWidth,
                        height: 5,
                        child: const IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: AppColors.ink,
                              borderRadius: BorderRadius.all(
                                Radius.circular(2.5),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if (phone.front == DemoPhoneFront.homeButton) ...[
              // The earpiece, with the front camera to its left.
              Positioned(
                top: bezel.top / 2 - 3,
                left: (phone.body.width - 52) / 2,
                width: 52,
                height: 6,
                child: const _Black(radius: 3),
              ),
              Positioned(
                top: bezel.top / 2 - 5,
                left: phone.body.width / 2 - 26 - 28,
                width: 10,
                height: 10,
                child: const _Black(radius: 5),
              ),
              Positioned(
                top: bezel.top + screen.height + (bezel.bottom - 62) / 2,
                left: (phone.body.width - 62) / 2,
                width: 62,
                height: 62,
                child: const DecoratedBox(
                  decoration: ShapeDecoration(
                    shape: CircleBorder(
                      side: BorderSide(color: Color(0xFF55594F), width: 2),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  double get _gestureBarWidth => phone.isIPhone ? 134 : 108;
}

/// A black part of the phone's front, such as a camera, rounded by
/// [radius].
class _Black extends StatelessWidget {
  const _Black({required this.radius});

  final double radius;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFF0B0C0A),
        borderRadius: BorderRadius.circular(radius),
      ),
    ),
  );
}

/// The time, the signal and the battery at the top of the screen, laid out
/// as [phone] does it.
class _StatusBar extends StatelessWidget {
  const _StatusBar({required this.phone});

  final DemoPhone phone;

  @override
  Widget build(BuildContext context) {
    final small = phone.front == DemoPhoneFront.homeButton;
    final iconSize = small ? 13.0 : 16.0;
    final clock = _Clock(
      style: TextStyle(
        fontSize: small ? 12 : (phone.isIPhone ? 16 : 14),
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
      ),
    );
    final icons = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.signal_cellular_alt, size: iconSize, color: AppColors.ink),
        const SizedBox(width: 4),
        Icon(Icons.wifi, size: iconSize, color: AppColors.ink),
        const SizedBox(width: 4),
        // An iPhone's battery lies on its side.
        RotatedBox(
          quarterTurns: phone.isIPhone ? 1 : 0,
          child: Icon(
            Icons.battery_full,
            size: iconSize + 2,
            color: AppColors.ink,
          ),
        ),
      ],
    );

    return Material(
      // Gives the text its style: the status bar lies outside the app.
      type: MaterialType.transparency,
      child: switch (phone.front) {
        // The time and the icons on either side of the cut-out.
        DemoPhoneFront.island => Row(
          children: [
            Expanded(child: Center(child: clock)),
            const SizedBox(width: 126),
            Expanded(child: Center(child: icons)),
          ],
        ),
        DemoPhoneFront.homeButton => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Stack(
            alignment: Alignment.center,
            children: [
              clock,
              Align(alignment: Alignment.centerRight, child: icons),
            ],
          ),
        ),
        DemoPhoneFront.punchHole => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Row(children: [clock, const Spacer(), icons]),
        ),
      },
    );
  }
}

/// The time now, as hours and minutes; it follows the clock.
class _Clock extends HookWidget {
  const _Clock({required this.style});

  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final now = useState(DateTime.now());
    useEffect(() {
      final timer = Timer.periodic(
        const Duration(seconds: 10),
        (_) => now.value = DateTime.now(),
      );
      return timer.cancel;
    }, const []);

    final time = now.value;
    return Text(
      '${time.hour}:${time.minute.toString().padLeft(2, '0')}',
      style: style,
    );
  }
}

/// What the app is, that this is a demo, the choice of phones, the choice
/// of the language and the way to the code.
class _About extends StatelessWidget {
  const _About({required this.phone, required this.onPhoneSelected});

  final DemoPhone phone;
  final ValueChanged<DemoPhone> onPhoneSelected;

  static const _repositoryUrl =
      'https://github.com/BartlomiejTkaczyk/gym_force';

  // The words are read first, then the phones and the languages in their
  // order, then the link: by position alone, the rows of choices and the
  // link mix.
  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    child: Material(
      // Gives the text its style: the frame lies outside the app's screens.
      type: MaterialType.transparency,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Gym Force',
            style: TextStyle(
              fontSize: 40,
              height: 1.2,
              fontWeight: FontWeight.w700,
              letterSpacing: -1,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            context.l10n.demoFrameAbout,
            style: const TextStyle(
              fontSize: 17,
              height: 1.45,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            context.l10n.demoFrameNote,
            style: const TextStyle(
              fontSize: 15,
              height: 1.45,
              color: AppColors.inkMuted,
            ),
          ),
          const SizedBox(height: 28),
          _Heading(context.l10n.demoFramePhoneTitle),
          const SizedBox(height: 10),
          Semantics(
            container: true,
            sortKey: const OrdinalSortKey(0),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (index, option) in DemoPhone.values.indexed)
                  _Chip(
                    label: option.label,
                    order: index,
                    selected: option == phone,
                    onTap: () => onPhoneSelected(option),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          _Heading(context.l10n.demoFrameLanguageTitle),
          const SizedBox(height: 10),
          Semantics(
            container: true,
            sortKey: const OrdinalSortKey(1),
            child: const _Languages(),
          ),
          const SizedBox(height: 28),
          Semantics(
            // Its own node: otherwise the whole panel would read as the link.
            container: true,
            sortKey: const OrdinalSortKey(2),
            child: _Link(
              label: context.l10n.demoFrameCodeLink,
              url: _repositoryUrl,
            ),
          ),
        ],
      ),
    ),
  );
}

/// The name of a choice in the panel, over its chips.
class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: AppColors.inkMuted,
    ),
  );
}

/// The app's languages, each under its own name; the one the app is shown
/// in is dark. A tap chooses a language as the picker on Profile does, so
/// the two always agree.
class _Languages extends ConsumerWidget {
  const _Languages();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final shown = ref.watch(appLocaleProvider).languageCode;
    final options = [
      for (final choice in LanguageChoice.values)
        if (choice.languageCode != null) choice,
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final (index, option) in options.indexed)
          _Chip(
            label: switch (option) {
              LanguageChoice.system => l10n.settingLanguageSystem,
              LanguageChoice.german => l10n.settingLanguageGerman,
              LanguageChoice.english => l10n.settingLanguageEnglish,
              LanguageChoice.spanish => l10n.settingLanguageSpanish,
              LanguageChoice.french => l10n.settingLanguageFrench,
              LanguageChoice.polish => l10n.settingLanguagePolish,
              LanguageChoice.portuguese => l10n.settingLanguagePortuguese,
              LanguageChoice.hindi => l10n.settingLanguageHindi,
            },
            order: index,
            selected: option.languageCode == shown,
            onTap: () =>
                ref.read(chosenLanguageProvider.notifier).choose(option),
          ),
      ],
    );
  }
}

/// One phone or language in its choice; the [selected] one is dark.
class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.order,
    required this.selected,
    required this.onTap,
  });

  final String label;

  /// Its place in the choice, which screen readers follow.
  final int order;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    sortKey: OrdinalSortKey(order.toDouble()),
    button: true,
    selected: selected,
    child: MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.night900 : AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? AppColors.night900 : AppColors.rule,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: selected ? AppColors.surface : AppColors.ink,
            ),
          ),
        ),
      ),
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
