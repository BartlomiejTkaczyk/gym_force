import 'package:flutter/widgets.dart';

/// What the front of a phone has on it besides the screen.
enum DemoPhoneFront {
  /// A pill-shaped cut-out at the top of the screen.
  island,

  /// A round camera hole at the top of the screen.
  punchHole,

  /// A plain screen between a top edge with the earpiece and a bottom edge
  /// with a round home button.
  homeButton,
}

/// A phone the demo can show the app in. Sizes are in logical pixels, as
/// the app sees them on that phone.
enum DemoPhone {
  iPhone15(
    label: 'iPhone 15',
    screen: Size(393, 852),
    screenRadius: 55,
    bezel: EdgeInsets.all(12),
    safeArea: EdgeInsets.only(top: 59, bottom: 34),
    front: DemoPhoneFront.island,
  ),
  iPhoneSe(
    label: 'iPhone SE',
    screen: Size(375, 667),
    screenRadius: 0,
    bezel: EdgeInsets.symmetric(horizontal: 18, vertical: 96),
    safeArea: EdgeInsets.only(top: 20),
    front: DemoPhoneFront.homeButton,
  ),
  pixel8(
    label: 'Pixel 8',
    screen: Size(412, 915),
    screenRadius: 34,
    bezel: EdgeInsets.all(9),
    safeArea: EdgeInsets.only(top: 40, bottom: 24),
    front: DemoPhoneFront.punchHole,
  ),
  galaxyS24(
    label: 'Galaxy S24',
    screen: Size(360, 780),
    screenRadius: 30,
    bezel: EdgeInsets.all(8),
    safeArea: EdgeInsets.only(top: 36, bottom: 24),
    front: DemoPhoneFront.punchHole,
  );

  const DemoPhone({
    required this.label,
    required this.screen,
    required this.screenRadius,
    required this.bezel,
    required this.safeArea,
    required this.front,
  });

  /// The name shown in the list of phones.
  final String label;

  final Size screen;

  /// How round the corners of the screen are; 0 for square ones.
  final double screenRadius;

  /// The dark edge between the screen and the outside of the phone.
  final EdgeInsets bezel;

  /// The parts of the screen the app keeps its content out of: the status
  /// bar at the top and the gesture bar at the bottom.
  final EdgeInsets safeArea;

  final DemoPhoneFront front;

  /// The whole front of the phone: the screen and its edge.
  Size get body => bezel.inflateSize(screen);

  /// How round the corners of the phone are.
  double get bodyRadius => switch (front) {
    DemoPhoneFront.homeButton => 58,
    _ => screenRadius + bezel.left,
  };

  /// Whether it is an iPhone, which draws its status bar its own way.
  bool get isIPhone => front != DemoPhoneFront.punchHole;
}
