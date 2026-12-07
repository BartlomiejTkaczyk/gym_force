/// The Polish form of a noun to follow [count]: [one] for 1, [few] for 2–4,
/// 22–24 and so on, [many] for the rest, e.g. "ćwiczenie", "ćwiczenia",
/// "ćwiczeń".
String plural(int count, String one, String few, String many) {
  if (count == 1) return one;
  final ones = count % 10;
  final tens = count % 100;
  if (ones >= 2 && ones <= 4 && (tens < 12 || tens > 14)) return few;
  return many;
}
