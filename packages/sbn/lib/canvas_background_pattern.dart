enum CanvasBackgroundPattern(
  /// The pattern name used for serialization.
  /// Do not display this to the user: instead use [localizedName].
  final String name, {

  /// Whether this pattern has elements along the page edges that may need to be
  /// clipped.
  final bool requiresClipping = false,
}) {
  /// No background pattern
  none(''),

  /// College ruled paper (ltr): horizontal lines with one
  /// vertical line along the left margin
  collegeLtr('college'),

  /// College ruled paper (rtl): horizontal lines with one
  /// vertical line along the right margin
  collegeRtl('college-rtl'),

  /// Horizontal lines. This is the same as college ruled paper
  /// but without the vertical line
  lined('lined'),

  /// A grid of squares
  grid('grid', requiresClipping: true),

  /// A grid of dots. This is the same as "grid" except it has dots on the
  /// corners instead of the whole square border.
  dots('dots', requiresClipping: true),

  /// Music staffs
  staffs('staffs'),

  /// Music tablature
  ///
  /// Like staffs but with 6 lines instead of 5 (and 5 spaces instead of 4).
  tablature('tablature'),

  /// Cornell notes
  cornell('cornell'),

  /// Calligraphy practice sheet: Roman capitals (30°, 7 nib-widths)
  calligraphyRomanUpper('calligraphy-roman-upper'),

  /// Calligraphy practice sheet: Roman lowercase (30°, 2:4:2 nib-widths)
  calligraphyRomanLower('calligraphy-roman-lower'),

  /// Calligraphy practice sheet: Blackletter Gothic capitals (45°, 7 nib-widths)
  calligraphyGothicUpper('calligraphy-gothic-upper'),

  /// Calligraphy practice sheet: Blackletter Gothic lowercase (45°, 2:5:2 nib-widths)
  calligraphyGothicLower('calligraphy-gothic-lower');

  /// Whether this pattern is a calligraphy practice sheet.
  bool get isCalligraphy => switch (this) {
    .calligraphyRomanUpper ||
    .calligraphyRomanLower ||
    .calligraphyGothicUpper ||
    .calligraphyGothicLower => true,
    _ => false,
  };

  static CanvasBackgroundPattern fromName(String? name) {
    return values.firstWhere(
      (pattern) => pattern.name == name,
      orElse: () => CanvasBackgroundPattern.none,
    );
  }
}
