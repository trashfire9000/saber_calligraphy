import 'package:material_ui/material_ui.dart';

/// A single calligraphic pen stroke in normalized nib-width (`nw`) coordinates.
///
/// The y-axis increases downward from the top guide line (`y = 0`) of the row.
class const CalligraphyDuctusStroke(
  final List<Offset> points, {

  /// Which side of the stroke's initial direction to place the stroke-order
  /// arrow & number: `-1.0` = left of travel, `+1.0` = right of travel,
  /// `0.0` = centered just behind the stroke start.
  final double arrowSide = -1.0,

  /// Additional nudge (in `nw` units) for the arrow & stroke number.
  final Offset arrowShift = Offset.zero,
});

/// Ordered calligraphic ductus for one character.
class const CalligraphyGlyph({
  required final String letter,

  /// Logical character width in nib-widths (`nw`), used to space exemplar and
  /// traceable ghost copies across the practice row.
  required final double widthNw,

  /// Ordered pen strokes (Stroke 1, Stroke 2, ...).
  required final List<CalligraphyDuctusStroke> strokes,
});

// ============================================================================
// ROMAN CAPITALS (Foundational / Roman Hand)
// Pen angle: 30°, Cap height: 7 nib-widths (y: 0.0 cap line -> 7.0 baseline)
// Midline: y = 3.5. Nib vertical extent at 30° is ±0.25 nw, so stems span
// y = 0.30 .. 6.70 to sit cleanly on the cap line and baseline.
// ============================================================================
const romanUpperGlyphs = [
  // A: 1 = down-left hairline, 2 = down-right thick stem, 3 = crossbar
  CalligraphyGlyph(
    letter: 'A',
    widthNw: 6.2,
    strokes: [
      CalligraphyDuctusStroke(
        [Offset(3.1, 0.35), Offset(0.65, 6.7)],
        arrowSide: 1.0,
        arrowShift: Offset(-0.2, -0.2),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.1, 0.35), Offset(5.55, 6.7)],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, -0.2),
      ),
      CalligraphyDuctusStroke(
        [Offset(1.55, 4.45), Offset(4.65, 4.45)],
        arrowSide: 1.0,
        arrowShift: Offset(0, 0.25),
      ),
    ],
  ),

  // B: 1 = stem, 2 = upper bowl, 3 = lower bowl
  CalligraphyGlyph(
    letter: 'B',
    widthNw: 5.2,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.8, 0.35),
        Offset(0.8, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.8, 0.35),
          Offset(3.1, 0.35),
          Offset(4.35, 1.0),
          Offset(4.45, 1.95),
          Offset(3.8, 2.95),
          Offset(2.7, 3.35),
          Offset(0.8, 3.35),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, -0.1),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(0.8, 3.35),
          Offset(3.2, 3.35),
          Offset(4.55, 4.05),
          Offset(4.75, 5.15),
          Offset(4.15, 6.25),
          Offset(2.9, 6.7),
          Offset(0.8, 6.7),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(1.8, -0.1),
      ),
    ],
  ),

  // C: 1 = sweeping left crescent, 2 = upper right arch
  CalligraphyGlyph(
    letter: 'C',
    widthNw: 5.8,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(3.8, 0.35),
          Offset(2.1, 0.65),
          Offset(0.95, 1.85),
          Offset(0.65, 3.5),
          Offset(0.95, 5.2),
          Offset(2.15, 6.35),
          Offset(3.85, 6.7),
          Offset(5.45, 6.15),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.4, 0.1),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.8, 0.35), Offset(4.75, 0.55), Offset(5.4, 1.05)],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, -0.15),
      ),
    ],
  ),

  // D: 1 = vertical stem, 2 = full rounded bowl
  CalligraphyGlyph(
    letter: 'D',
    widthNw: 6.0,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.35),
        Offset(0.85, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.85, 0.35),
          Offset(2.85, 0.35),
          Offset(4.6, 1.05),
          Offset(5.45, 2.4),
          Offset(5.55, 3.55),
          Offset(5.3, 4.9),
          Offset(4.35, 6.15),
          Offset(2.75, 6.7),
          Offset(0.85, 6.7),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.5, -0.1),
      ),
    ],
  ),

  // E: 1 = stem, 2 = top bar, 3 = middle bar, 4 = bottom bar
  CalligraphyGlyph(
    letter: 'E',
    widthNw: 4.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.35),
        Offset(0.85, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(0.85, 0.35), Offset(4.4, 0.35)],
        arrowSide: -1.0,
        arrowShift: Offset(0.3, -0.1),
      ),
      CalligraphyDuctusStroke(
        [Offset(0.85, 3.4), Offset(3.8, 3.4)],
        arrowSide: -1.0,
        arrowShift: Offset(0.6, 0.0),
      ),
      CalligraphyDuctusStroke(
        [Offset(0.85, 6.7), Offset(4.5, 6.7)],
        arrowSide: 1.0,
        arrowShift: Offset(0.5, 0.15),
      ),
    ],
  ),

  // F: 1 = stem, 2 = top bar, 3 = middle bar
  CalligraphyGlyph(
    letter: 'F',
    widthNw: 4.6,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.35),
        Offset(0.85, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(0.85, 0.35), Offset(4.35, 0.35)],
        arrowSide: -1.0,
        arrowShift: Offset(0.3, -0.1),
      ),
      CalligraphyDuctusStroke(
        [Offset(0.85, 3.5), Offset(3.65, 3.5)],
        arrowSide: 1.0,
        arrowShift: Offset(0.5, 0.1),
      ),
    ],
  ),

  // G: 1 = C crescent, 2 = top arch, 3 = horizontal spur, 4 = vertical leg
  CalligraphyGlyph(
    letter: 'G',
    widthNw: 6.2,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(3.8, 0.35),
          Offset(2.1, 0.65),
          Offset(0.95, 1.85),
          Offset(0.65, 3.5),
          Offset(0.95, 5.2),
          Offset(2.15, 6.35),
          Offset(3.85, 6.7),
          Offset(5.45, 6.15),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.4, 0.1),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.8, 0.35), Offset(4.8, 0.55), Offset(5.45, 1.05)],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.75, 3.85), Offset(5.45, 3.85)],
        arrowSide: -1.0,
        arrowShift: Offset(-0.1, -0.1),
      ),
      CalligraphyDuctusStroke(
        [Offset(5.45, 3.85), Offset(5.45, 6.25)],
        arrowSide: -1.0,
        arrowShift: Offset(0.15, 0.2),
      ),
    ],
  ),

  // H: 1 = left stem, 2 = right stem, 3 = crossbar
  CalligraphyGlyph(
    letter: 'H',
    widthNw: 5.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.35),
        Offset(0.85, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(4.95, 0.35),
        Offset(4.95, 6.7),
      ], arrowSide: -1.0),
      CalligraphyDuctusStroke(
        [Offset(0.85, 3.45), Offset(4.95, 3.45)],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, -0.05),
      ),
    ],
  ),

  // I: 1 = vertical stem
  CalligraphyGlyph(
    letter: 'I',
    widthNw: 2.2,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(1.1, 0.35),
        Offset(1.1, 6.7),
      ], arrowSide: -1.0),
    ],
  ),

  // J: 1 = stem curving left at bottom
  CalligraphyGlyph(
    letter: 'J',
    widthNw: 4.2,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(3.3, 0.35),
        Offset(3.3, 4.9),
        Offset(3.05, 6.1),
        Offset(2.15, 6.65),
        Offset(1.1, 6.5),
        Offset(0.55, 6.0),
      ], arrowSide: -1.0),
    ],
  ),

  // K: 1 = stem, 2 = upper diagonal hairline, 3 = lower thick leg
  CalligraphyGlyph(
    letter: 'K',
    widthNw: 5.6,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.35),
        Offset(0.85, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(4.9, 0.35), Offset(0.95, 3.75)],
        arrowSide: 1.0,
        arrowShift: Offset(0.15, -0.2),
      ),
      CalligraphyDuctusStroke(
        [Offset(2.2, 2.75), Offset(5.15, 6.7)],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, 0.0),
      ),
    ],
  ),

  // L: 1 = stem, 2 = foot bar
  CalligraphyGlyph(
    letter: 'L',
    widthNw: 4.6,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.35),
        Offset(0.85, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(0.85, 6.7), Offset(4.4, 6.7)],
        arrowSide: -1.0,
        arrowShift: Offset(0.6, -0.1),
      ),
    ],
  ),

  // M: 1 = left leg, 2 = left diagonal down, 3 = right diagonal up/down, 4 = right leg
  CalligraphyGlyph(
    letter: 'M',
    widthNw: 7.4,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(1.15, 0.35),
        Offset(0.65, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(1.15, 0.35), Offset(3.7, 6.45)],
        arrowSide: -1.0,
        arrowShift: Offset(0.1, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(6.25, 0.35), Offset(3.7, 6.45)],
        arrowSide: 1.0,
        arrowShift: Offset(-0.1, -0.15),
      ),
      CalligraphyDuctusStroke([
        Offset(6.25, 0.35),
        Offset(6.75, 6.7),
      ], arrowSide: -1.0),
    ],
  ),

  // N: 1 = left stem, 2 = thick diagonal, 3 = right stem
  CalligraphyGlyph(
    letter: 'N',
    widthNw: 5.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.35),
        Offset(0.85, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(0.85, 0.35), Offset(4.95, 6.7)],
        arrowSide: -1.0,
        arrowShift: Offset(0.25, -0.15),
      ),
      CalligraphyDuctusStroke([
        Offset(4.95, 0.35),
        Offset(4.95, 6.7),
      ], arrowSide: -1.0),
    ],
  ),

  // O: 1 = left semicircle, 2 = right semicircle
  CalligraphyGlyph(
    letter: 'O',
    widthNw: 6.6,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(3.3, 0.35),
          Offset(1.7, 0.75),
          Offset(0.75, 2.0),
          Offset(0.6, 3.5),
          Offset(0.8, 5.05),
          Offset(1.75, 6.3),
          Offset(3.3, 6.7),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.35, -0.05),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(3.3, 0.35),
          Offset(4.9, 0.75),
          Offset(5.85, 2.0),
          Offset(6.0, 3.5),
          Offset(5.8, 5.05),
          Offset(4.85, 6.3),
          Offset(3.3, 6.7),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, -0.05),
      ),
    ],
  ),

  // P: 1 = stem, 2 = upper bowl
  CalligraphyGlyph(
    letter: 'P',
    widthNw: 5.0,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.35),
        Offset(0.85, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.85, 0.35),
          Offset(3.0, 0.35),
          Offset(4.3, 0.95),
          Offset(4.55, 2.05),
          Offset(4.15, 3.2),
          Offset(2.95, 3.8),
          Offset(0.85, 3.8),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, -0.1),
      ),
    ],
  ),

  // Q: 1 = left O, 2 = right O, 3 = sweeping tail
  CalligraphyGlyph(
    letter: 'Q',
    widthNw: 7.0,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(3.3, 0.35),
          Offset(1.7, 0.75),
          Offset(0.75, 2.0),
          Offset(0.6, 3.5),
          Offset(0.8, 5.05),
          Offset(1.75, 6.3),
          Offset(3.3, 6.7),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.35, -0.05),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(3.3, 0.35),
          Offset(4.9, 0.75),
          Offset(5.85, 2.0),
          Offset(6.0, 3.5),
          Offset(5.8, 5.05),
          Offset(4.85, 6.3),
          Offset(3.3, 6.7),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, -0.05),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.75, 5.45), Offset(5.15, 6.35), Offset(6.65, 7.1)],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, 0.35),
      ),
    ],
  ),

  // R: 1 = stem, 2 = bowl, 3 = diagonal leg
  CalligraphyGlyph(
    letter: 'R',
    widthNw: 5.5,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.35),
        Offset(0.85, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.85, 0.35),
          Offset(3.0, 0.35),
          Offset(4.25, 0.95),
          Offset(4.45, 2.05),
          Offset(4.0, 3.15),
          Offset(2.85, 3.7),
          Offset(0.85, 3.7),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, -0.1),
      ),
      CalligraphyDuctusStroke(
        [Offset(2.55, 3.7), Offset(3.95, 5.25), Offset(5.05, 6.7)],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, 0.0),
      ),
    ],
  ),

  // S: 1 = main S spine, 2 = upper finish, 3 = lower finish
  CalligraphyGlyph(
    letter: 'S',
    widthNw: 4.8,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(3.45, 0.45),
          Offset(2.05, 0.4),
          Offset(1.0, 1.05),
          Offset(0.95, 2.15),
          Offset(1.85, 3.05),
          Offset(3.25, 3.75),
          Offset(4.2, 4.75),
          Offset(4.1, 5.95),
          Offset(2.85, 6.65),
          Offset(1.25, 6.55),
          Offset(0.65, 6.1),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.35, -0.1),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.45, 0.45), Offset(4.2, 0.85)],
        arrowSide: -1.0,
        arrowShift: Offset(0.25, -0.15),
      ),
    ],
  ),

  // T: 1 = top crossbar, 2 = central vertical stem
  CalligraphyGlyph(
    letter: 'T',
    widthNw: 5.4,
    strokes: [
      CalligraphyDuctusStroke(
        [Offset(0.55, 0.35), Offset(4.85, 0.35)],
        arrowSide: -1.0,
        arrowShift: Offset(0.0, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(2.7, 0.35), Offset(2.7, 6.7)],
        arrowSide: -1.0,
        arrowShift: Offset(0.1, 0.8),
      ),
    ],
  ),

  // U: 1 = left stem curving into bottom, 2 = right stem
  CalligraphyGlyph(
    letter: 'U',
    widthNw: 5.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.35),
        Offset(0.85, 4.75),
        Offset(1.25, 6.0),
        Offset(2.45, 6.65),
        Offset(3.9, 6.5),
        Offset(4.95, 5.65),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(4.95, 0.35),
        Offset(4.95, 6.7),
      ], arrowSide: -1.0),
    ],
  ),

  // V: 1 = thick down-right diagonal, 2 = hairline down-left diagonal
  CalligraphyGlyph(
    letter: 'V',
    widthNw: 6.0,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.65, 0.35),
        Offset(3.0, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(5.35, 0.35),
        Offset(3.0, 6.7),
      ], arrowSide: -1.0),
    ],
  ),

  // W: 4 alternating thick/thin diagonals
  CalligraphyGlyph(
    letter: 'W',
    widthNw: 8.2,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.6, 0.35),
        Offset(2.15, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(4.1, 0.55), Offset(2.15, 6.7)],
        arrowSide: 1.0,
        arrowShift: Offset(-0.15, -0.25),
      ),
      CalligraphyDuctusStroke(
        [Offset(4.1, 0.55), Offset(6.05, 6.7)],
        arrowSide: -1.0,
        arrowShift: Offset(0.15, -0.25),
      ),
      CalligraphyDuctusStroke([
        Offset(7.6, 0.35),
        Offset(6.05, 6.7),
      ], arrowSide: -1.0),
    ],
  ),

  // X: 1 = thick down-right diagonal, 2 = hairline down-left diagonal
  CalligraphyGlyph(
    letter: 'X',
    widthNw: 5.6,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.75, 0.35),
        Offset(4.85, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(4.85, 0.35),
        Offset(0.75, 6.7),
      ], arrowSide: -1.0),
    ],
  ),

  // Y: 1 = upper left diagonal, 2 = upper right diagonal, 3 = lower stem
  CalligraphyGlyph(
    letter: 'Y',
    widthNw: 5.6,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.65, 0.35),
        Offset(2.8, 3.65),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(4.95, 0.35),
        Offset(2.8, 3.65),
      ], arrowSide: -1.0),
      CalligraphyDuctusStroke(
        [Offset(2.8, 3.65), Offset(2.8, 6.7)],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, 0.35),
      ),
    ],
  ),

  // Z: 1 = top bar, 2 = diagonal down-left, 3 = bottom bar
  CalligraphyGlyph(
    letter: 'Z',
    widthNw: 5.2,
    strokes: [
      CalligraphyDuctusStroke(
        [Offset(0.65, 0.35), Offset(4.55, 0.35)],
        arrowSide: -1.0,
        arrowShift: Offset(0.0, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(4.55, 0.35), Offset(0.65, 6.7)],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, 0.35),
      ),
      CalligraphyDuctusStroke(
        [Offset(0.65, 6.7), Offset(4.65, 6.7)],
        arrowSide: 1.0,
        arrowShift: Offset(0.4, 0.15),
      ),
    ],
  ),
];

// ============================================================================
// ROMAN LOWERCASE (Edward Johnston Foundational Hand)
// Pen angle: 30°, Proportions: 2 : 4 : 2 = 8 nib-widths total
// y = 0.0 ascender | y = 2.0 waist (x-height) | y = 6.0 baseline | y = 8.0 descender
// ============================================================================
const romanLowerGlyphs = [
  // a: 1 = top arch + right stem, 2 = lower counter bowl
  CalligraphyGlyph(
    letter: 'a',
    widthNw: 4.4,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(1.0, 2.65),
          Offset(2.15, 2.2),
          Offset(3.35, 2.6),
          Offset(3.6, 3.6),
          Offset(3.6, 5.75),
          Offset(4.05, 5.65),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.0, -0.25),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(3.55, 3.85),
          Offset(2.1, 3.95),
          Offset(0.95, 4.45),
          Offset(0.8, 5.25),
          Offset(1.45, 5.75),
          Offset(2.55, 5.65),
          Offset(3.55, 5.15),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.6, 0.0),
      ),
    ],
  ),

  // b: 1 = ascender stem, 2 = right-side bowl
  CalligraphyGlyph(
    letter: 'b',
    widthNw: 4.6,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.3),
        Offset(0.85, 5.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.95, 2.7),
          Offset(2.15, 2.25),
          Offset(3.45, 2.65),
          Offset(4.0, 3.95),
          Offset(3.65, 5.2),
          Offset(2.4, 5.75),
          Offset(0.9, 5.45),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.45, -0.2),
      ),
    ],
  ),

  // c: 1 = left bowl, 2 = top arch
  CalligraphyGlyph(
    letter: 'c',
    widthNw: 4.1,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(2.65, 2.25),
          Offset(1.45, 2.55),
          Offset(0.8, 3.5),
          Offset(0.85, 4.7),
          Offset(1.55, 5.55),
          Offset(2.75, 5.75),
          Offset(3.75, 5.3),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.35, -0.05),
      ),
      CalligraphyDuctusStroke(
        [Offset(2.65, 2.25), Offset(3.55, 2.55)],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, -0.2),
      ),
    ],
  ),

  // d: 1 = left bowl, 2 = ascender stem down
  CalligraphyGlyph(
    letter: 'd',
    widthNw: 4.6,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(3.7, 2.65),
          Offset(2.45, 2.25),
          Offset(1.25, 2.7),
          Offset(0.75, 3.95),
          Offset(1.15, 5.25),
          Offset(2.35, 5.75),
          Offset(3.7, 5.35),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.4, -0.15),
      ),
      CalligraphyDuctusStroke([
        Offset(3.75, 0.3),
        Offset(3.75, 5.7),
        Offset(4.15, 5.6),
      ], arrowSide: -1.0),
    ],
  ),

  // e: 1 = c-bowl, 2 = upper loop + crossbar
  CalligraphyGlyph(
    letter: 'e',
    widthNw: 4.2,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(2.45, 2.25),
          Offset(1.3, 2.6),
          Offset(0.75, 3.65),
          Offset(0.9, 4.85),
          Offset(1.75, 5.65),
          Offset(2.95, 5.75),
          Offset(3.85, 5.25),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.3, -0.05),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(2.45, 2.25),
          Offset(3.4, 2.6),
          Offset(3.75, 3.55),
          Offset(2.55, 3.95),
          Offset(0.95, 4.15),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.25, -0.15),
      ),
    ],
  ),

  // f: 1 = hooked ascender stem, 2 = crossbar
  CalligraphyGlyph(
    letter: 'f',
    widthNw: 3.6,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(3.15, 0.55),
          Offset(2.55, 0.25),
          Offset(1.85, 0.65),
          Offset(1.6, 1.75),
          Offset(1.6, 5.75),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.25, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(0.65, 2.3), Offset(3.15, 2.3)],
        arrowSide: 1.0,
        arrowShift: Offset(-0.1, 0.2),
      ),
    ],
  ),

  // g: 1 = upper bowl left, 2 = upper bowl right, 3 = ear, 4 = lower loop
  CalligraphyGlyph(
    letter: 'g',
    widthNw: 4.6,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(2.35, 2.25),
          Offset(1.3, 2.55),
          Offset(0.85, 3.4),
          Offset(1.25, 4.25),
          Offset(2.35, 4.5),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.3, -0.15),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(2.35, 2.25),
          Offset(3.35, 2.55),
          Offset(3.65, 3.4),
          Offset(3.25, 4.25),
          Offset(2.35, 4.5),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.3, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.15, 2.4), Offset(4.1, 2.2)],
        arrowSide: -1.0,
        arrowShift: Offset(0.75, -0.35),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(1.55, 4.45),
          Offset(0.85, 5.2),
          Offset(1.35, 5.85),
          Offset(2.75, 6.05),
          Offset(3.8, 6.65),
          Offset(3.55, 7.55),
          Offset(2.25, 7.8),
          Offset(1.0, 7.45),
          Offset(0.85, 6.65),
          Offset(1.6, 6.0),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.4, 0.3),
      ),
    ],
  ),

  // h: 1 = ascender stem, 2 = shoulder arch + right leg
  CalligraphyGlyph(
    letter: 'h',
    widthNw: 4.5,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.3),
        Offset(0.85, 5.75),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.95, 3.15),
          Offset(1.85, 2.3),
          Offset(3.05, 2.3),
          Offset(3.65, 3.1),
          Offset(3.65, 5.75),
          Offset(4.05, 5.65),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, -0.3),
      ),
    ],
  ),

  // i: 1 = short stem, 2 = dot
  CalligraphyGlyph(
    letter: 'i',
    widthNw: 2.2,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(1.1, 2.25),
        Offset(1.1, 5.75),
        Offset(1.5, 5.65),
      ], arrowSide: -1.0),
      CalligraphyDuctusStroke(
        [Offset(1.05, 0.95), Offset(1.15, 1.3)],
        arrowSide: -1.0,
        arrowShift: Offset(0.15, -0.2),
      ),
    ],
  ),

  // j: 1 = descender stem with hook, 2 = dot
  CalligraphyGlyph(
    letter: 'j',
    widthNw: 2.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(2.0, 2.25),
        Offset(2.0, 6.35),
        Offset(1.7, 7.4),
        Offset(0.95, 7.75),
        Offset(0.45, 7.55),
      ], arrowSide: -1.0),
      CalligraphyDuctusStroke(
        [Offset(1.95, 0.95), Offset(2.05, 1.3)],
        arrowSide: -1.0,
        arrowShift: Offset(0.15, -0.2),
      ),
    ],
  ),

  // k: 1 = ascender stem, 2 = upper diagonal in, 3 = lower leg out
  CalligraphyGlyph(
    letter: 'k',
    widthNw: 4.5,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.3),
        Offset(0.85, 5.75),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(3.75, 2.25), Offset(0.95, 4.3)],
        arrowSide: 1.0,
        arrowShift: Offset(0.25, -0.25),
      ),
      CalligraphyDuctusStroke(
        [Offset(1.85, 3.65), Offset(3.85, 5.75)],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, 0.0),
      ),
    ],
  ),

  // l: 1 = ascender stem with small foot
  CalligraphyGlyph(
    letter: 'l',
    widthNw: 2.3,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(1.0, 0.3),
        Offset(1.0, 5.7),
        Offset(1.5, 5.65),
      ], arrowSide: -1.0),
    ],
  ),

  // m: 1 = left stem, 2 = first arch, 3 = second arch
  CalligraphyGlyph(
    letter: 'm',
    widthNw: 6.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.8, 2.25),
        Offset(0.8, 5.75),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.9, 3.15),
          Offset(1.75, 2.25),
          Offset(2.85, 2.3),
          Offset(3.35, 3.1),
          Offset(3.35, 5.75),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.3, -0.35),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(3.45, 3.15),
          Offset(4.3, 2.25),
          Offset(5.4, 2.3),
          Offset(5.9, 3.1),
          Offset(5.9, 5.75),
          Offset(6.3, 5.65),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, -0.35),
      ),
    ],
  ),

  // n: 1 = left stem, 2 = arch + right stem
  CalligraphyGlyph(
    letter: 'n',
    widthNw: 4.5,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 2.25),
        Offset(0.85, 5.75),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.95, 3.15),
          Offset(1.85, 2.25),
          Offset(3.05, 2.3),
          Offset(3.65, 3.1),
          Offset(3.65, 5.75),
          Offset(4.05, 5.65),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, -0.3),
      ),
    ],
  ),

  // o: 1 = left half, 2 = right half
  CalligraphyGlyph(
    letter: 'o',
    widthNw: 4.6,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(2.3, 2.25),
          Offset(1.25, 2.6),
          Offset(0.7, 3.55),
          Offset(0.75, 4.55),
          Offset(1.3, 5.45),
          Offset(2.3, 5.75),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.3, -0.15),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(2.3, 2.25),
          Offset(3.35, 2.6),
          Offset(3.9, 3.55),
          Offset(3.85, 4.55),
          Offset(3.3, 5.45),
          Offset(2.3, 5.75),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.3, -0.15),
      ),
    ],
  ),

  // p: 1 = descender stem, 2 = bowl
  CalligraphyGlyph(
    letter: 'p',
    widthNw: 4.6,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 2.25),
        Offset(0.85, 7.75),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.95, 2.7),
          Offset(2.15, 2.25),
          Offset(3.45, 2.65),
          Offset(4.0, 3.95),
          Offset(3.65, 5.2),
          Offset(2.4, 5.75),
          Offset(0.9, 5.45),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.45, -0.25),
      ),
    ],
  ),

  // q: 1 = bowl, 2 = descender stem
  CalligraphyGlyph(
    letter: 'q',
    widthNw: 4.6,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(3.7, 2.65),
          Offset(2.45, 2.25),
          Offset(1.25, 2.7),
          Offset(0.75, 3.95),
          Offset(1.15, 5.25),
          Offset(2.35, 5.75),
          Offset(3.7, 5.35),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.4, -0.2),
      ),
      CalligraphyDuctusStroke([
        Offset(3.75, 2.25),
        Offset(3.75, 7.75),
      ], arrowSide: -1.0),
    ],
  ),

  // r: 1 = short stem, 2 = shoulder branch
  CalligraphyGlyph(
    letter: 'r',
    widthNw: 3.5,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 2.25),
        Offset(0.85, 5.75),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.95, 3.25),
          Offset(1.75, 2.35),
          Offset(2.75, 2.3),
          Offset(3.15, 2.6),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.3, -0.25),
      ),
    ],
  ),

  // s: 1 = S curve, 2 = upper finial
  CalligraphyGlyph(
    letter: 's',
    widthNw: 3.6,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(2.5, 2.3),
          Offset(1.45, 2.3),
          Offset(0.85, 2.85),
          Offset(0.95, 3.55),
          Offset(1.9, 4.05),
          Offset(2.9, 4.55),
          Offset(2.95, 5.3),
          Offset(2.05, 5.75),
          Offset(0.85, 5.65),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.35, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(2.5, 2.3), Offset(3.05, 2.65)],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, -0.2),
      ),
    ],
  ),

  // t: 1 = stem curving right at foot, 2 = crossbar
  CalligraphyGlyph(
    letter: 't',
    widthNw: 3.4,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(1.35, 1.05),
          Offset(1.35, 5.15),
          Offset(1.7, 5.7),
          Offset(2.55, 5.7),
          Offset(3.0, 5.4),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.15, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(0.55, 2.3), Offset(2.85, 2.3)],
        arrowSide: 1.0,
        arrowShift: Offset(-0.15, 0.2),
      ),
    ],
  ),

  // u: 1 = left stem + bottom curve, 2 = right stem
  CalligraphyGlyph(
    letter: 'u',
    widthNw: 4.5,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 2.25),
        Offset(0.85, 4.95),
        Offset(1.4, 5.65),
        Offset(2.55, 5.7),
        Offset(3.55, 4.95),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(3.65, 2.25),
        Offset(3.65, 5.75),
        Offset(4.05, 5.65),
      ], arrowSide: -1.0),
    ],
  ),

  // v: 1 = thick down-right, 2 = hairline down-left
  CalligraphyGlyph(
    letter: 'v',
    widthNw: 4.3,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.65, 2.25),
        Offset(2.15, 5.75),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(3.65, 2.25),
        Offset(2.15, 5.75),
      ], arrowSide: -1.0),
    ],
  ),

  // w: 4 diagonals
  CalligraphyGlyph(
    letter: 'w',
    widthNw: 6.4,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.6, 2.25),
        Offset(1.75, 5.75),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(3.2, 2.35), Offset(1.75, 5.75)],
        arrowSide: 1.0,
        arrowShift: Offset(-0.1, -0.3),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.2, 2.35), Offset(4.65, 5.75)],
        arrowSide: -1.0,
        arrowShift: Offset(0.1, -0.3),
      ),
      CalligraphyDuctusStroke([
        Offset(5.8, 2.25),
        Offset(4.65, 5.75),
      ], arrowSide: -1.0),
    ],
  ),

  // x: 1 = thick down-right, 2 = hairline down-left
  CalligraphyGlyph(
    letter: 'x',
    widthNw: 4.2,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.7, 2.25),
        Offset(3.5, 5.75),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(3.5, 2.25),
        Offset(0.7, 5.75),
      ], arrowSide: -1.0),
    ],
  ),

  // y: 1 = left diagonal, 2 = long right diagonal into descender
  CalligraphyGlyph(
    letter: 'y',
    widthNw: 4.4,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.7, 2.25),
        Offset(2.2, 5.65),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(3.75, 2.25),
        Offset(2.2, 5.75),
        Offset(1.45, 7.25),
        Offset(0.75, 7.7),
      ], arrowSide: -1.0),
    ],
  ),

  // z: 1 = top bar, 2 = diagonal, 3 = bottom bar
  CalligraphyGlyph(
    letter: 'z',
    widthNw: 4.0,
    strokes: [
      CalligraphyDuctusStroke(
        [Offset(0.7, 2.3), Offset(3.35, 2.3)],
        arrowSide: -1.0,
        arrowShift: Offset(0.0, -0.2),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.35, 2.3), Offset(0.7, 5.75)],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, 0.25),
      ),
      CalligraphyDuctusStroke(
        [Offset(0.7, 5.75), Offset(3.45, 5.75)],
        arrowSide: 1.0,
        arrowShift: Offset(0.3, 0.15),
      ),
    ],
  ),
];

// ============================================================================
// BLACKLETTER GOTHIC CAPITALS (Textura Quadrata Majuscules)
// Pen angle: 45°, Cap height: 7 nib-widths (y: 0.0 cap line -> 7.0 baseline)
// Midline: y = 3.5. Crisp 45° diamonds, broken arches, and decorative stems.
// ============================================================================
const gothicUpperGlyphs = [
  // A: 1 = top diamond cap, 2 = left broken stem, 3 = right heavy stem, 4 = crossbar
  CalligraphyGlyph(
    letter: 'A',
    widthNw: 6.0,
    strokes: [
      CalligraphyDuctusStroke(
        [Offset(1.1, 1.35), Offset(2.6, 0.4), Offset(4.6, 0.4)],
        arrowSide: -1.0,
        arrowShift: Offset(0.0, -0.2),
      ),
      CalligraphyDuctusStroke(
        [Offset(2.6, 0.55), Offset(1.3, 3.65), Offset(0.85, 6.6)],
        arrowSide: 1.0,
        arrowShift: Offset(-0.2, 0.3),
      ),
      CalligraphyDuctusStroke([
        Offset(4.6, 0.45),
        Offset(4.6, 6.2),
        Offset(5.35, 6.65),
      ], arrowSide: -1.0),
      CalligraphyDuctusStroke(
        [Offset(1.15, 4.35), Offset(4.8, 4.35)],
        arrowSide: 1.0,
        arrowShift: Offset(0.1, 0.25),
      ),
    ],
  ),

  // B: 1 = left stem + foot, 2 = top bar + upper broken bowl, 3 = lower bowl
  CalligraphyGlyph(
    letter: 'B',
    widthNw: 5.5,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.45),
        Offset(0.85, 6.6),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.85, 0.45),
          Offset(3.65, 0.45),
          Offset(4.6, 1.4),
          Offset(4.6, 2.55),
          Offset(3.6, 3.4),
          Offset(0.95, 3.4),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, -0.15),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(3.45, 3.4),
          Offset(4.8, 4.35),
          Offset(4.8, 5.7),
          Offset(3.75, 6.6),
          Offset(0.85, 6.6),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, 0.0),
      ),
    ],
  ),

  // C: 1 = angular left bracket, 2 = top diamond bar, 3 = inner vertical accent
  CalligraphyGlyph(
    letter: 'C',
    widthNw: 5.5,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(3.4, 0.45),
          Offset(1.4, 1.35),
          Offset(0.85, 2.65),
          Offset(0.85, 4.65),
          Offset(1.65, 6.1),
          Offset(3.55, 6.6),
          Offset(4.95, 5.95),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.35, 0.0),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.4, 0.45), Offset(4.75, 1.15)],
        arrowSide: -1.0,
        arrowShift: Offset(0.25, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(2.2, 1.55), Offset(2.2, 5.5)],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, 0.3),
      ),
    ],
  ),

  // D: 1 = left stem, 2 = top bar + right angular wall + foot
  CalligraphyGlyph(
    letter: 'D',
    widthNw: 5.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(1.15, 0.85),
        Offset(1.15, 6.45),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.65, 0.45),
          Offset(3.5, 0.45),
          Offset(4.95, 1.65),
          Offset(5.05, 5.15),
          Offset(3.7, 6.6),
          Offset(0.65, 6.6),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.5, -0.15),
      ),
    ],
  ),

  // E: 1 = angular C-spine, 2 = top cap, 3 = inner vertical, 4 = crossbar
  CalligraphyGlyph(
    letter: 'E',
    widthNw: 5.2,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(3.3, 0.45),
          Offset(1.25, 1.35),
          Offset(0.85, 2.65),
          Offset(0.85, 4.65),
          Offset(1.65, 6.1),
          Offset(3.45, 6.6),
          Offset(4.75, 6.05),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.35, 0.0),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.3, 0.45), Offset(4.65, 1.1)],
        arrowSide: -1.0,
        arrowShift: Offset(0.25, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(2.1, 1.45), Offset(2.1, 5.55)],
        arrowSide: -1.0,
        arrowShift: Offset(0.15, 0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(1.1, 3.55), Offset(4.3, 3.55)],
        arrowSide: -1.0,
        arrowShift: Offset(0.8, 0.0),
      ),
    ],
  ),

  // F: 1 = stem + foot, 2 = top diamond bar, 3 = middle crossbar
  CalligraphyGlyph(
    letter: 'F',
    widthNw: 4.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(1.15, 0.45),
        Offset(1.15, 6.2),
        Offset(0.65, 6.65),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(0.65, 0.45), Offset(4.4, 0.45)],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(1.15, 3.55), Offset(3.85, 3.55)],
        arrowSide: 1.0,
        arrowShift: Offset(0.4, 0.15),
      ),
    ],
  ),

  // G: 1 = angular C-body, 2 = top bar, 3 = right wall + inner spur
  CalligraphyGlyph(
    letter: 'G',
    widthNw: 5.8,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(3.35, 0.45),
          Offset(1.3, 1.4),
          Offset(0.85, 2.75),
          Offset(0.85, 4.75),
          Offset(1.75, 6.15),
          Offset(3.65, 6.6),
          Offset(5.05, 5.75),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.35, 0.0),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.35, 0.45), Offset(4.85, 1.25)],
        arrowSide: -1.0,
        arrowShift: Offset(0.25, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.55, 3.65), Offset(5.05, 3.65), Offset(5.05, 5.85)],
        arrowSide: -1.0,
        arrowShift: Offset(0.25, -0.15),
      ),
    ],
  ),

  // H: 1 = tall left stem, 2 = right stem + diamond foot, 3 = Gothic crossbar
  CalligraphyGlyph(
    letter: 'H',
    widthNw: 5.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.95, 0.45),
        Offset(0.95, 6.6),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(4.75, 0.45),
        Offset(4.75, 6.05),
        Offset(3.95, 6.65),
      ], arrowSide: -1.0),
      CalligraphyDuctusStroke(
        [Offset(0.95, 3.45), Offset(4.75, 3.45)],
        arrowSide: 1.0,
        arrowShift: Offset(0.55, 0.15),
      ),
    ],
  ),

  // I: 1 = top diamond bar, 2 = curved Gothic stem + foot
  CalligraphyGlyph(
    letter: 'I',
    widthNw: 3.4,
    strokes: [
      CalligraphyDuctusStroke(
        [Offset(0.65, 0.45), Offset(2.65, 0.45)],
        arrowSide: -1.0,
        arrowShift: Offset(0.0, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(1.85, 0.45), Offset(1.85, 5.95), Offset(0.85, 6.65)],
        arrowSide: -1.0,
        arrowShift: Offset(0.15, 0.7),
      ),
    ],
  ),

  // J: 1 = top cap, 2 = long Gothic stem hooking left
  CalligraphyGlyph(
    letter: 'J',
    widthNw: 3.8,
    strokes: [
      CalligraphyDuctusStroke(
        [Offset(1.2, 0.45), Offset(3.2, 0.45)],
        arrowSide: -1.0,
        arrowShift: Offset(0.0, -0.15),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(2.75, 0.45),
          Offset(2.75, 5.45),
          Offset(1.95, 6.55),
          Offset(0.75, 6.45),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.15, 0.7),
      ),
    ],
  ),

  // K: 1 = left stem, 2 = upper broken arm, 3 = lower kicking leg
  CalligraphyGlyph(
    letter: 'K',
    widthNw: 5.5,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.95, 0.45),
        Offset(0.95, 6.6),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(4.55, 0.45), Offset(3.3, 2.0), Offset(1.1, 3.65)],
        arrowSide: 1.0,
        arrowShift: Offset(0.2, -0.2),
      ),
      CalligraphyDuctusStroke(
        [Offset(2.35, 2.85), Offset(4.25, 5.45), Offset(4.95, 6.6)],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, 0.0),
      ),
    ],
  ),

  // L: 1 = stem, 2 = angled Gothic foot
  CalligraphyGlyph(
    letter: 'L',
    widthNw: 4.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(1.1, 0.45),
        Offset(1.1, 6.55),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(0.65, 6.6), Offset(4.35, 6.6)],
        arrowSide: -1.0,
        arrowShift: Offset(0.6, -0.15),
      ),
    ],
  ),

  // M: 1 = left curved wall, 2 = middle arch + stem, 3 = right arch + stem
  CalligraphyGlyph(
    letter: 'M',
    widthNw: 7.4,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(2.15, 0.45),
          Offset(0.9, 1.5),
          Offset(0.75, 4.95),
          Offset(1.75, 6.6),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.3, 0.0),
      ),
      CalligraphyDuctusStroke(
        [Offset(2.15, 0.45), Offset(3.7, 1.2), Offset(3.7, 6.6)],
        arrowSide: -1.0,
        arrowShift: Offset(0.1, -0.25),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(3.75, 1.2),
          Offset(5.4, 0.45),
          Offset(6.45, 1.35),
          Offset(6.45, 5.95),
          Offset(5.6, 6.65),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, -0.25),
      ),
    ],
  ),

  // N: 1 = left stem, 2 = thick diagonal, 3 = right stem
  CalligraphyGlyph(
    letter: 'N',
    widthNw: 5.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.95, 0.45),
        Offset(0.95, 6.6),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(0.95, 0.65), Offset(4.75, 6.55)],
        arrowSide: -1.0,
        arrowShift: Offset(0.3, -0.15),
      ),
      CalligraphyDuctusStroke([
        Offset(4.75, 0.45),
        Offset(4.75, 6.6),
      ], arrowSide: -1.0),
    ],
  ),

  // O: 1 = left angular arc, 2 = right angular arc, 3 = inner vertical ornament
  CalligraphyGlyph(
    letter: 'O',
    widthNw: 6.0,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(3.0, 0.45),
          Offset(1.3, 1.45),
          Offset(0.8, 3.5),
          Offset(1.3, 5.65),
          Offset(3.0, 6.6),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.35, -0.05),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(3.0, 0.45),
          Offset(4.7, 1.45),
          Offset(5.2, 3.5),
          Offset(4.7, 5.65),
          Offset(3.0, 6.6),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, -0.05),
      ),
      CalligraphyDuctusStroke(
        [Offset(2.15, 1.45), Offset(2.15, 5.55)],
        arrowSide: -1.0,
        arrowShift: Offset(0.1, 0.35),
      ),
    ],
  ),

  // P: 1 = left stem, 2 = top bar + angular bowl
  CalligraphyGlyph(
    letter: 'P',
    widthNw: 5.2,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.95, 0.45),
        Offset(0.95, 6.6),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.95, 0.45),
          Offset(3.55, 0.45),
          Offset(4.6, 1.45),
          Offset(4.6, 2.95),
          Offset(3.45, 3.9),
          Offset(0.95, 3.9),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, -0.15),
      ),
    ],
  ),

  // Q: 1 = left O, 2 = right O, 3 = Gothic diagonal tail
  CalligraphyGlyph(
    letter: 'Q',
    widthNw: 6.4,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(3.0, 0.45),
          Offset(1.3, 1.45),
          Offset(0.8, 3.5),
          Offset(1.3, 5.65),
          Offset(3.0, 6.6),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.35, -0.05),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(3.0, 0.45),
          Offset(4.7, 1.45),
          Offset(5.2, 3.5),
          Offset(4.7, 5.65),
          Offset(3.0, 6.6),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, -0.05),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.35, 5.2), Offset(5.95, 7.0)],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, 0.3),
      ),
    ],
  ),

  // R: 1 = stem, 2 = angular bowl, 3 = diagonal leg
  CalligraphyGlyph(
    letter: 'R',
    widthNw: 5.6,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.95, 0.45),
        Offset(0.95, 6.6),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.95, 0.45),
          Offset(3.55, 0.45),
          Offset(4.55, 1.45),
          Offset(4.55, 2.85),
          Offset(3.45, 3.75),
          Offset(0.95, 3.75),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(2.65, 3.75), Offset(4.85, 6.6)],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, 0.0),
      ),
    ],
  ),

  // S: 1 = top angular cap, 2 = heavy diagonal spine, 3 = bottom sweeping curve
  CalligraphyGlyph(
    letter: 'S',
    widthNw: 5.2,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(4.45, 1.1),
          Offset(3.1, 0.45),
          Offset(1.4, 0.95),
          Offset(1.0, 2.1),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(0.15, -0.2),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(1.0, 2.1),
          Offset(4.35, 4.45),
          Offset(4.2, 5.8),
          Offset(2.75, 6.6),
          Offset(0.85, 6.15),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.35, 0.2),
      ),
    ],
  ),

  // T: 1 = sweeping top bar, 2 = curved Gothic stem + base
  CalligraphyGlyph(
    letter: 'T',
    widthNw: 5.4,
    strokes: [
      CalligraphyDuctusStroke(
        [Offset(0.65, 0.45), Offset(4.75, 0.45)],
        arrowSide: -1.0,
        arrowShift: Offset(0.0, -0.15),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(2.7, 0.55),
          Offset(2.0, 2.45),
          Offset(2.0, 5.6),
          Offset(3.15, 6.6),
          Offset(4.55, 6.2),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.3, 0.55),
      ),
    ],
  ),

  // U: 1 = left stem + angular foot, 2 = right stem
  CalligraphyGlyph(
    letter: 'U',
    widthNw: 5.6,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.95, 0.45),
        Offset(0.95, 5.45),
        Offset(2.1, 6.6),
        Offset(4.55, 6.2),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(4.65, 0.45),
        Offset(4.65, 6.6),
      ], arrowSide: -1.0),
    ],
  ),

  // V: 1 = left curved/angled wall, 2 = right stem
  CalligraphyGlyph(
    letter: 'V',
    widthNw: 5.6,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.8, 0.45),
        Offset(2.75, 6.6),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(4.8, 0.45),
        Offset(2.75, 6.6),
      ], arrowSide: -1.0),
    ],
  ),

  // W: 4 crisp Gothic strokes
  CalligraphyGlyph(
    letter: 'W',
    widthNw: 7.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.7, 0.45),
        Offset(2.15, 6.6),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(3.9, 0.65), Offset(2.15, 6.6)],
        arrowSide: 1.0,
        arrowShift: Offset(-0.15, -0.2),
      ),
      CalligraphyDuctusStroke(
        [Offset(3.9, 0.65), Offset(5.65, 6.6)],
        arrowSide: -1.0,
        arrowShift: Offset(0.15, -0.2),
      ),
      CalligraphyDuctusStroke([
        Offset(7.1, 0.45),
        Offset(5.65, 6.6),
      ], arrowSide: -1.0),
    ],
  ),

  // X: 1 = thick diagonal, 2 = crossing diagonal, 3 = Gothic center bar
  CalligraphyGlyph(
    letter: 'X',
    widthNw: 5.6,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.85, 0.45),
        Offset(4.75, 6.6),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(4.75, 0.45),
        Offset(0.85, 6.6),
      ], arrowSide: -1.0),
      CalligraphyDuctusStroke(
        [Offset(1.45, 3.55), Offset(4.15, 3.55)],
        arrowSide: 1.0,
        arrowShift: Offset(-0.3, 0.25),
      ),
    ],
  ),

  // Y: 1 = left arm, 2 = right arm curving down to base
  CalligraphyGlyph(
    letter: 'Y',
    widthNw: 5.4,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.8, 0.45),
        Offset(2.65, 3.75),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(4.65, 0.45),
        Offset(2.65, 3.75),
        Offset(2.1, 5.75),
        Offset(1.05, 6.6),
      ], arrowSide: -1.0),
    ],
  ),

  // Z: 1 = top bar, 2 = diagonal, 3 = bottom bar, 4 = Gothic center bar
  CalligraphyGlyph(
    letter: 'Z',
    widthNw: 5.2,
    strokes: [
      CalligraphyDuctusStroke(
        [Offset(0.75, 0.45), Offset(4.45, 0.45)],
        arrowSide: -1.0,
        arrowShift: Offset(0.0, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(4.45, 0.45), Offset(0.75, 6.6)],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, 0.3),
      ),
      CalligraphyDuctusStroke(
        [Offset(0.75, 6.6), Offset(4.55, 6.6)],
        arrowSide: 1.0,
        arrowShift: Offset(0.4, 0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(1.6, 3.55), Offset(3.6, 3.55)],
        arrowSide: -1.0,
        arrowShift: Offset(0.4, 0.0),
      ),
    ],
  ),
];

// ============================================================================
// BLACKLETTER GOTHIC LOWERCASE (Textura Quadrata Minuscules)
// Pen angle: 45°, Proportions: 2 : 5 : 2 = 9 nib-widths total
// y = 0.0 ascender | y = 2.0 waist | y = 7.0 baseline | y = 9.0 descender
// ============================================================================
const gothicLowerGlyphs = [
  // a: 1 = top diamond cap, 2 = right vertical + foot, 3 = middle bar, 4 = left wall + bottom diamond
  CalligraphyGlyph(
    letter: 'a',
    widthNw: 3.8,
    strokes: [
      CalligraphyDuctusStroke(
        [Offset(0.75, 2.75), Offset(1.85, 2.2), Offset(3.0, 2.85)],
        arrowSide: -1.0,
        arrowShift: Offset(0.0, -0.25),
      ),
      CalligraphyDuctusStroke([
        Offset(3.0, 2.85),
        Offset(3.0, 6.35),
        Offset(3.45, 6.65),
      ], arrowSide: -1.0),
      CalligraphyDuctusStroke(
        [Offset(2.95, 4.3), Offset(0.85, 4.85)],
        arrowSide: 1.0,
        arrowShift: Offset(-0.5, -0.1),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(0.85, 4.85),
          Offset(0.85, 6.15),
          Offset(1.65, 6.65),
          Offset(2.95, 6.1),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.2, 0.25),
      ),
    ],
  ),

  // b: 1 = ascender stem, 2 = bottom diamond foot, 3 = shoulder + right wall
  CalligraphyGlyph(
    letter: 'b',
    widthNw: 3.9,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.9, 0.45),
        Offset(0.9, 6.5),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(0.9, 6.2), Offset(1.85, 6.7), Offset(3.15, 6.05)],
        arrowSide: 1.0,
        arrowShift: Offset(0.2, 0.2),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(0.95, 2.95),
          Offset(2.15, 2.25),
          Offset(3.15, 2.95),
          Offset(3.15, 6.05),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, -0.25),
      ),
    ],
  ),

  // c: 1 = left vertical wall + bottom diamond, 2 = top diamond cap
  CalligraphyGlyph(
    letter: 'c',
    widthNw: 3.4,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.9, 2.85),
        Offset(0.9, 6.1),
        Offset(1.75, 6.7),
        Offset(2.95, 6.1),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(0.9, 2.85), Offset(1.9, 2.25), Offset(2.95, 2.85)],
        arrowSide: -1.0,
        arrowShift: Offset(0.25, -0.25),
      ),
    ],
  ),

  // d: 1 = left wall + bottom diamond, 2 = angled ascender top + right wall
  CalligraphyGlyph(
    letter: 'd',
    widthNw: 3.9,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.9, 2.95),
        Offset(0.9, 6.1),
        Offset(1.8, 6.7),
        Offset(3.1, 6.05),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(1.4, 0.65), Offset(3.1, 1.85), Offset(3.1, 6.05)],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, -0.2),
      ),
    ],
  ),

  // e: 1 = left wall + bottom diamond, 2 = top diamond + short right, 3 = diagonal bar
  CalligraphyGlyph(
    letter: 'e',
    widthNw: 3.6,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.9, 2.85),
        Offset(0.9, 6.1),
        Offset(1.8, 6.7),
        Offset(3.05, 6.1),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.9, 2.85),
          Offset(1.95, 2.25),
          Offset(3.0, 2.95),
          Offset(3.0, 4.15),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.25, -0.25),
      ),
      CalligraphyDuctusStroke(
        [Offset(1.0, 4.85), Offset(2.95, 4.1)],
        arrowSide: 1.0,
        arrowShift: Offset(0.25, 0.25),
      ),
    ],
  ),

  // f: 1 = tall stem, 2 = top hook diamond, 3 = crossbar
  CalligraphyGlyph(
    letter: 'f',
    widthNw: 3.3,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(1.45, 0.8),
        Offset(1.45, 6.65),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(1.45, 0.8), Offset(2.35, 0.35), Offset(2.9, 0.8)],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, -0.25),
      ),
      CalligraphyDuctusStroke(
        [Offset(0.6, 2.55), Offset(2.8, 2.55)],
        arrowSide: 1.0,
        arrowShift: Offset(0.65, 0.25),
      ),
    ],
  ),

  // g: 1 = left wall, 2 = top diamond + right descender tail, 3 = mid floor
  CalligraphyGlyph(
    letter: 'g',
    widthNw: 3.9,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.9, 2.85),
        Offset(0.9, 5.55),
        Offset(1.75, 6.15),
        Offset(3.05, 5.65),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.9, 2.85),
          Offset(2.05, 2.25),
          Offset(3.1, 2.85),
          Offset(3.1, 7.65),
          Offset(1.9, 8.6),
          Offset(0.85, 8.15),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.3, -0.25),
      ),
    ],
  ),

  // h: 1 = ascender stem, 2 = top arch + right wall sweeping below baseline
  CalligraphyGlyph(
    letter: 'h',
    widthNw: 3.9,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.9, 0.45),
        Offset(0.9, 6.6),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.95, 2.95),
          Offset(2.1, 2.25),
          Offset(3.15, 2.95),
          Offset(3.15, 6.55),
          Offset(2.45, 7.45),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, -0.25),
      ),
    ],
  ),

  // i: 1 = top diamond, 2 = minim stem + bottom diamond, 3 = hairline dot
  CalligraphyGlyph(
    letter: 'i',
    widthNw: 2.3,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.75, 2.5),
        Offset(1.2, 2.85),
        Offset(1.2, 6.35),
        Offset(1.65, 6.65),
      ], arrowSide: -1.0),
      CalligraphyDuctusStroke(
        [Offset(1.05, 0.9), Offset(1.35, 1.25)],
        arrowSide: -1.0,
        arrowShift: Offset(0.15, -0.2),
      ),
    ],
  ),

  // j: 1 = minim stem into descender hook, 2 = diamond dot
  CalligraphyGlyph(
    letter: 'j',
    widthNw: 2.6,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(1.3, 2.5),
        Offset(1.75, 2.85),
        Offset(1.75, 7.55),
        Offset(0.8, 8.55),
      ], arrowSide: -1.0),
      CalligraphyDuctusStroke(
        [Offset(1.6, 0.9), Offset(1.9, 1.25)],
        arrowSide: -1.0,
        arrowShift: Offset(0.15, -0.2),
      ),
    ],
  ),

  // k: 1 = ascender stem, 2 = upper Gothic loop, 3 = lower leg
  CalligraphyGlyph(
    letter: 'k',
    widthNw: 3.9,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.9, 0.45),
        Offset(0.9, 6.65),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(1.0, 3.0),
          Offset(2.25, 2.25),
          Offset(3.1, 2.95),
          Offset(2.35, 4.1),
          Offset(1.1, 4.6),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, -0.25),
      ),
      CalligraphyDuctusStroke(
        [Offset(1.85, 4.35), Offset(3.25, 6.65)],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, 0.0),
      ),
    ],
  ),

  // l: 1 = ascender stem + diamond foot
  CalligraphyGlyph(
    letter: 'l',
    widthNw: 2.3,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.95, 0.45),
        Offset(0.95, 6.35),
        Offset(1.5, 6.65),
      ], arrowSide: -1.0),
    ],
  ),

  // m: 3 crisp Textura Quadrata minims
  CalligraphyGlyph(
    letter: 'm',
    widthNw: 5.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.55, 2.5),
        Offset(0.95, 2.85),
        Offset(0.95, 6.6),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(1.0, 2.85),
          Offset(1.95, 2.25),
          Offset(2.9, 2.85),
          Offset(2.9, 6.6),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, -0.35),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(2.95, 2.85),
          Offset(3.9, 2.25),
          Offset(4.85, 2.85),
          Offset(4.85, 6.35),
          Offset(5.3, 6.65),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.25, -0.35),
      ),
    ],
  ),

  // n: 2 crisp Textura Quadrata minims
  CalligraphyGlyph(
    letter: 'n',
    widthNw: 3.9,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.55, 2.5),
        Offset(0.95, 2.85),
        Offset(0.95, 6.6),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(1.0, 2.85),
          Offset(2.05, 2.25),
          Offset(3.05, 2.85),
          Offset(3.05, 6.35),
          Offset(3.5, 6.65),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.3, -0.3),
      ),
    ],
  ),

  // o: 1 = left wall + bottom diamond, 2 = top diamond + right wall
  CalligraphyGlyph(
    letter: 'o',
    widthNw: 3.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.9, 2.9),
        Offset(0.9, 6.05),
        Offset(1.9, 6.7),
        Offset(2.95, 6.05),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.9, 2.9),
          Offset(1.9, 2.25),
          Offset(2.95, 2.9),
          Offset(2.95, 6.05),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.3, -0.25),
      ),
    ],
  ),

  // p: 1 = descender stem, 2 = top diamond + right wall + bottom diamond
  CalligraphyGlyph(
    letter: 'p',
    widthNw: 3.9,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.9, 2.5),
        Offset(0.9, 8.55),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.95, 2.95),
          Offset(2.05, 2.25),
          Offset(3.1, 2.95),
          Offset(3.1, 6.05),
          Offset(1.95, 6.7),
          Offset(0.95, 6.15),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, -0.25),
      ),
    ],
  ),

  // q: 1 = left wall + bottom diamond, 2 = top diamond + descender stem
  CalligraphyGlyph(
    letter: 'q',
    widthNw: 3.9,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.9, 2.9),
        Offset(0.9, 6.05),
        Offset(1.95, 6.7),
        Offset(3.05, 6.05),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(0.9, 2.9),
          Offset(2.05, 2.25),
          Offset(3.1, 2.85),
          Offset(3.1, 8.55),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.35, -0.25),
      ),
    ],
  ),

  // r: 1 = minim stem + diamond foot, 2 = crisp diamond shoulder
  CalligraphyGlyph(
    letter: 'r',
    widthNw: 3.1,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.55, 2.5),
        Offset(0.95, 2.85),
        Offset(0.95, 6.35),
        Offset(1.45, 6.65),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(1.0, 3.0), Offset(1.95, 2.25), Offset(2.65, 2.75)],
        arrowSide: -1.0,
        arrowShift: Offset(0.25, -0.25),
      ),
    ],
  ),

  // s: 1 = top diamond, 2 = diagonal spine, 3 = bottom diamond
  CalligraphyGlyph(
    letter: 's',
    widthNw: 3.4,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(2.75, 2.7),
          Offset(1.75, 2.25),
          Offset(0.85, 2.85),
          Offset(0.85, 3.8),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(0.15, -0.25),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(0.85, 3.8),
          Offset(2.8, 5.05),
          Offset(2.8, 6.05),
          Offset(1.8, 6.7),
          Offset(0.75, 6.2),
        ],
        arrowSide: 1.0,
        arrowShift: Offset(-0.35, 0.2),
      ),
    ],
  ),

  // t: 1 = stem rising slightly above waist + diamond foot, 2 = crossbar
  CalligraphyGlyph(
    letter: 't',
    widthNw: 3.2,
    strokes: [
      CalligraphyDuctusStroke(
        [
          Offset(1.15, 1.35),
          Offset(1.15, 6.1),
          Offset(1.95, 6.7),
          Offset(2.8, 6.2),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.15, -0.15),
      ),
      CalligraphyDuctusStroke(
        [Offset(0.55, 2.55), Offset(2.65, 2.55)],
        arrowSide: -1.0,
        arrowShift: Offset(0.45, -0.2),
      ),
    ],
  ),

  // u: 1 = left minim + bottom diamond join, 2 = right minim
  CalligraphyGlyph(
    letter: 'u',
    widthNw: 3.9,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.55, 2.5),
        Offset(0.95, 2.85),
        Offset(0.95, 6.1),
        Offset(1.85, 6.7),
        Offset(3.0, 6.1),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(3.05, 2.45),
        Offset(3.05, 6.35),
        Offset(3.5, 6.65),
      ], arrowSide: -1.0),
    ],
  ),

  // v: 1 = left wall + bottom diamond, 2 = top cap + right wall
  CalligraphyGlyph(
    letter: 'v',
    widthNw: 3.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.55, 2.5),
        Offset(0.95, 2.9),
        Offset(0.95, 6.05),
        Offset(1.95, 6.7),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [
          Offset(2.25, 2.3),
          Offset(3.05, 2.9),
          Offset(3.05, 6.0),
          Offset(1.95, 6.7),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, -0.25),
      ),
    ],
  ),

  // w: 3 Gothic strokes forming double-v
  CalligraphyGlyph(
    letter: 'w',
    widthNw: 5.7,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.55, 2.5),
        Offset(0.95, 2.9),
        Offset(0.95, 6.05),
        Offset(1.85, 6.7),
        Offset(2.85, 6.1),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke(
        [Offset(2.9, 2.5), Offset(2.9, 6.05), Offset(3.85, 6.7)],
        arrowSide: -1.0,
        arrowShift: Offset(0.0, -0.35),
      ),
      CalligraphyDuctusStroke(
        [
          Offset(4.15, 2.3),
          Offset(4.95, 2.9),
          Offset(4.95, 6.0),
          Offset(3.85, 6.7),
        ],
        arrowSide: -1.0,
        arrowShift: Offset(0.25, -0.25),
      ),
    ],
  ),

  // x: 1 = thick diagonal, 2 = crossing hairline diagonal, 3 = small Gothic cross-tick
  CalligraphyGlyph(
    letter: 'x',
    widthNw: 3.8,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.75, 2.4),
        Offset(3.05, 6.65),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(3.05, 2.4),
        Offset(0.75, 6.65),
      ], arrowSide: -1.0),
      CalligraphyDuctusStroke(
        [Offset(1.15, 4.55), Offset(2.65, 4.55)],
        arrowSide: 1.0,
        arrowShift: Offset(-0.2, 0.25),
      ),
    ],
  ),

  // y: 1 = left minim + base, 2 = right minim sweeping into descender
  CalligraphyGlyph(
    letter: 'y',
    widthNw: 3.9,
    strokes: [
      CalligraphyDuctusStroke([
        Offset(0.55, 2.5),
        Offset(0.95, 2.85),
        Offset(0.95, 6.0),
        Offset(1.85, 6.6),
        Offset(3.0, 6.0),
      ], arrowSide: 1.0),
      CalligraphyDuctusStroke([
        Offset(3.05, 2.45),
        Offset(3.05, 7.45),
        Offset(1.9, 8.55),
        Offset(0.95, 8.2),
      ], arrowSide: -1.0),
    ],
  ),

  // z: 1 = top diamond bar, 2 = diagonal, 3 = bottom diamond bar
  CalligraphyGlyph(
    letter: 'z',
    widthNw: 3.6,
    strokes: [
      CalligraphyDuctusStroke(
        [Offset(0.75, 2.5), Offset(2.95, 2.5)],
        arrowSide: -1.0,
        arrowShift: Offset(0.0, -0.2),
      ),
      CalligraphyDuctusStroke(
        [Offset(2.95, 2.5), Offset(0.75, 6.55)],
        arrowSide: -1.0,
        arrowShift: Offset(0.2, 0.25),
      ),
      CalligraphyDuctusStroke(
        [Offset(0.75, 6.55), Offset(3.05, 6.55)],
        arrowSide: 1.0,
        arrowShift: Offset(0.3, 0.15),
      ),
    ],
  ),
];
