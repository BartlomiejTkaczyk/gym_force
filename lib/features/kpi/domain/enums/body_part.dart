/// A part of the body whose circumference is measured.
enum BodyPart {
  waist,
  arm,
  chest,
  thigh;

  /// The parts measured together, apart from the waist.
  static const limbs = [arm, chest, thigh];

  /// The lengths a measurement of the part can have, in millimetres.
  ({int min, int max}) get rangeMm => switch (this) {
    waist => (min: 400, max: 2009),
    arm => (min: 150, max: 809),
    chest => (min: 500, max: 2009),
    thigh => (min: 300, max: 1209),
  };
}
