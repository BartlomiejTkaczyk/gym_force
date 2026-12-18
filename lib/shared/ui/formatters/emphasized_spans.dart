import 'package:flutter/widgets.dart';

/// [text] in spans, with its first [part] in [style]: a sentence from the
/// ARB files in which one value stands out, wherever the language puts it.
List<TextSpan> emphasizedSpans(String text, String part, TextStyle style) {
  final start = text.indexOf(part);
  if (part.isEmpty || start < 0) return [TextSpan(text: text)];
  final end = start + part.length;
  return [
    if (start > 0) TextSpan(text: text.substring(0, start)),
    TextSpan(text: part, style: style),
    if (end < text.length) TextSpan(text: text.substring(end)),
  ];
}
