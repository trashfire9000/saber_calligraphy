import 'dart:math';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:saber/components/canvas/_calligraphy_stroke.dart';
import 'package:saber/components/canvas/calligraphy_practice_glyphs.dart';
import 'package:saber/data/extensions/color_extensions.dart';
import 'package:sbn/canvas_background_pattern.dart';

/// Proportions and metadata for a calligraphy practice sheet script.
class const CalligraphyScriptSpec({
  required final String title,
  required final double angleDegrees,
  required final double ascenderNw,
  required final double xHeightNw,
  required final double descenderNw,
  required final double? midlineNw,
  required final String ratioLabel,
  required final bool angularStrokes,
  required final List<CalligraphyGlyph> glyphs,
}) {
  double get angleRadians => angleDegrees * pi / 180;
  double get totalNw => ascenderNw + xHeightNw + descenderNw;
  double get waistNw => ascenderNw;
  double get baselineNw => ascenderNw + xHeightNw;
}

/// Renders 3:4 calligraphy practice sheets for Roman and Blackletter Gothic
/// capitals and lowercase alphabets.
///
/// Each alphabet spans 4 pages (7 rows per page: A–G, H–N, O–U, V–Z + 2 blank
/// rows; page 5+ renders blank ruled practice rows at the exact same nib-width
/// ratio).
class CalligraphyPracticePainter {
  static const rowsPerPage = 7;
  static const alphabetPageCount = 4;
  static const double sheetAspectRatio = 3 / 4;

  /// Normalized nib height relative to 1.0 nib width (`2.5 / 15 ≈ 0.165`).
  static const normalizedNibHeight = 0.165;

  static const _romanUpperSpec = CalligraphyScriptSpec(
    title: 'Roman Capitals',
    angleDegrees: 30,
    ascenderNw: 0,
    xHeightNw: 7,
    descenderNw: 0,
    midlineNw: 3.5,
    ratioLabel: '7 nw',
    angularStrokes: false,
    glyphs: romanUpperGlyphs,
  );

  static const _romanLowerSpec = CalligraphyScriptSpec(
    title: 'Roman Lowercase',
    angleDegrees: 30,
    ascenderNw: 2,
    xHeightNw: 4,
    descenderNw: 2,
    midlineNw: null,
    ratioLabel: '2:4:2 nw',
    angularStrokes: false,
    glyphs: romanLowerGlyphs,
  );

  static const _gothicUpperSpec = CalligraphyScriptSpec(
    title: 'Gothic Capitals',
    angleDegrees: 45,
    ascenderNw: 0,
    xHeightNw: 7,
    descenderNw: 0,
    midlineNw: 3.5,
    ratioLabel: '7 nw',
    angularStrokes: true,
    glyphs: gothicUpperGlyphs,
  );

  static const _gothicLowerSpec = CalligraphyScriptSpec(
    title: 'Gothic Lowercase',
    angleDegrees: 45,
    ascenderNw: 2,
    xHeightNw: 5,
    descenderNw: 2,
    midlineNw: null,
    ratioLabel: '2:5:2 nw',
    angularStrokes: true,
    glyphs: gothicLowerGlyphs,
  );

  /// Returns the script spec for a calligraphy [CanvasBackgroundPattern].
  static CalligraphyScriptSpec? specForPattern(
    CanvasBackgroundPattern pattern,
  ) => switch (pattern) {
    .calligraphyRomanUpper => _romanUpperSpec,
    .calligraphyRomanLower => _romanLowerSpec,
    .calligraphyGothicUpper => _gothicUpperSpec,
    .calligraphyGothicLower => _gothicLowerSpec,
    _ => null,
  };

  /// Computes the largest centered 3:4 practice sheet rectangle inside [size].
  static Rect computeSheetRect(Size size) {
    if (size.width <= 0 || size.height <= 0) return Rect.zero;
    if (size.width / size.height > sheetAspectRatio) {
      final width = size.height * sheetAspectRatio;
      return Rect.fromLTWH((size.width - width) / 2, 0, width, size.height);
    } else {
      final height = size.width / sheetAspectRatio;
      return Rect.fromLTWH(0, (size.height - height) / 2, size.width, height);
    }
  }

  /// Returns the slice of glyphs shown on [pageIndex] (0-indexed).
  ///
  /// Pages 0..3 display 7, 7, 7, and 5 letters respectively (covering all 26
  /// letters). Pages 4+ return an empty list so all 7 rows render as blank
  /// calligraphy guidelines for free practice.
  static List<CalligraphyGlyph> glyphsForPage(
    CalligraphyScriptSpec spec,
    int pageIndex,
  ) {
    if (pageIndex < 0) return const [];
    final start = pageIndex * rowsPerPage;
    if (start >= spec.glyphs.length) return const [];
    final end = min(start + rowsPerPage, spec.glyphs.length);
    return spec.glyphs.sublist(start, end);
  }

  // Lazy cache of a single unified (nw = 1.0) swept glyph Path keyed by
  // (pattern, letter). Combining all strokes into one Path ensures uniform
  // translucent ink without double-darkening at stroke intersections.
  static final Map<(CanvasBackgroundPattern, String), Path> _pathCache = {};

  static Path _glyphPath(
    CanvasBackgroundPattern pattern,
    CalligraphyScriptSpec spec,
    CalligraphyGlyph glyph,
  ) {
    return _pathCache.putIfAbsent((pattern, glyph.letter), () {
      final deltas = CalligraphyStroke.computeCornerOffsets(
        width: 1.0,
        height: normalizedNibHeight,
        angle: spec.angleRadians,
      );

      final combined = Path();
      for (final stroke in glyph.strokes) {
        final centerline = spec.angularStrokes
            ? stroke.points
            : CalligraphyStroke.buildSmoothCenterline(
                stroke.points,
                maxStep: 0.18,
                minSpacing: 0.05,
                maxSubdivisionsPerSpan: 24,
              );
        final polygon = CalligraphyStroke.sweepNibAlongCenterline(
          centerline,
          deltas,
        );
        if (polygon.isNotEmpty) {
          combined.addPolygon(polygon, true);
        }
      }
      return combined;
    });
  }

  /// Paints the complete 3:4 calligraphy practice sheet onto [canvas].
  static void paint({
    required Canvas canvas,
    required Size size,
    required CanvasBackgroundPattern pattern,
    required int pageIndex,
    required bool invert,
    required Color primaryColor,
    required Color secondaryColor,
    required int lineThickness,
    required bool preview,
  }) {
    final spec = specForPattern(pattern);
    if (spec == null) return;

    final sheetRect = computeSheetRect(size);
    if (sheetRect.isEmpty) return;

    final w = sheetRect.width;
    final h = sheetRect.height;
    final marginX = w * 0.045;
    final rowLeft = sheetRect.left + marginX;
    final rowRight = sheetRect.right - marginX;
    final headerH = h * 0.052;
    final marginBottom = h * 0.032;
    final bodyTop = sheetRect.top + headerH;
    final bodyH = h - headerH - marginBottom;
    final rowPitch = bodyH / rowsPerPage;
    final rowGuideH = rowPitch * 0.67;
    final nw = rowGuideH / spec.totalNw;

    final pageGlyphs = glyphsForPage(spec, pageIndex);

    // Subtle header with script specs and recommended pen size/angle.
    if (!preview) {
      _paintHeader(
        canvas: canvas,
        sheetRect: sheetRect,
        rowLeft: rowLeft,
        rowRight: rowRight,
        headerH: headerH,
        spec: spec,
        nw: nw,
        pageIndex: pageIndex,
        pageGlyphs: pageGlyphs,
        invert: invert,
        primaryColor: primaryColor,
      );
    }

    final strokeScale = max(0.7, lineThickness * 0.55) * (w / 1000.0);

    final mainGuidePaint = Paint()
      ..color = primaryColor.withValues(alpha: preview ? 0.50 : 0.28)
      ..strokeWidth = strokeScale * 1.15
      ..style = .stroke;

    final baselinePaint = Paint()
      ..color = primaryColor.withValues(alpha: preview ? 0.60 : 0.36)
      ..strokeWidth = strokeScale * 1.35
      ..style = .stroke;

    final auxGuidePaint = Paint()
      ..color = primaryColor.withValues(alpha: preview ? 0.35 : 0.20)
      ..strokeWidth = strokeScale * 0.9
      ..style = .stroke;

    final ladderPaint = Paint()
      ..color = primaryColor.withValues(alpha: preview ? 0.35 : 0.18)
      ..style = .fill;

    final inkBase = Colors.black.withInversion(invert);
    final exemplarPaint = Paint()
      ..color = inkBase.withValues(alpha: preview ? 0.68 : 0.44)
      ..style = .fill;

    final ghostPaint = Paint()
      ..color = inkBase.withValues(alpha: preview ? 0.24 : 0.12)
      ..style = .fill;

    final arrowColor = secondaryColor.withValues(alpha: 0.80);
    final arrowPaint = Paint()
      ..color = arrowColor
      ..strokeWidth = max(0.8, nw * 0.085)
      ..strokeCap = .round
      ..strokeJoin = .round
      ..style = .stroke;

    for (int row = 0; row < rowsPerPage; row++) {
      // Leave extra breathing space above the top guide for stroke-order arrows.
      final rowTop = bodyTop + row * rowPitch + (rowPitch - rowGuideH) * 0.58;

      _paintRowGuidelines(
        canvas: canvas,
        rowLeft: rowLeft,
        rowRight: rowRight,
        rowTop: rowTop,
        nw: nw,
        spec: spec,
        mainGuidePaint: mainGuidePaint,
        baselinePaint: baselinePaint,
        auxGuidePaint: auxGuidePaint,
        ladderPaint: ladderPaint,
        preview: preview,
      );

      if (row < pageGlyphs.length) {
        final glyph = pageGlyphs[row];
        final glyphPath = _glyphPath(pattern, spec, glyph);

        // Position exemplar just right of the nib-width ladder.
        final exemplarX = rowLeft + nw * 2.15;
        _drawGlyph(canvas, glyphPath, exemplarX, rowTop, nw, exemplarPaint);

        // Draw numbered stroke-order arrows on the exemplar (full editor view).
        if (!preview) {
          _paintStrokeArrows(
            canvas: canvas,
            glyph: glyph,
            originX: exemplarX,
            originY: rowTop,
            nw: nw,
            arrowPaint: arrowPaint,
            arrowColor: arrowColor,
          );
        }

        // Draw 2 faint traceable ghost copies leaving generous open space.
        final stride = max(glyph.widthNw + 2.5, 7.2) * nw;
        final maxGhostRight = rowRight - (rowRight - rowLeft) * 0.34;
        for (int copy = 1; copy <= 2; copy++) {
          final ghostX = exemplarX + stride * copy;
          if (ghostX + glyph.widthNw * nw <= maxGhostRight) {
            _drawGlyph(canvas, glyphPath, ghostX, rowTop, nw, ghostPaint);
          }
        }
      }
    }
  }

  static void _paintHeader({
    required Canvas canvas,
    required Rect sheetRect,
    required double rowLeft,
    required double rowRight,
    required double headerH,
    required CalligraphyScriptSpec spec,
    required double nw,
    required int pageIndex,
    required List<CalligraphyGlyph> pageGlyphs,
    required bool invert,
    required Color primaryColor,
  }) {
    final textColor = Colors.black
        .withInversion(invert)
        .withValues(alpha: 0.45);
    final fontSize = clampDouble(headerH * 0.34, 10, 26);
    final headerY = sheetRect.top + headerH * 0.42;

    // Tiny tilted nib orientation swatch on the far left of the header.
    final nibCenter = Offset(
      rowLeft + fontSize * 0.55,
      headerY + fontSize * 0.6,
    );
    canvas.save();
    canvas.translate(nibCenter.dx, nibCenter.dy);
    canvas.rotate(-spec.angleRadians);
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset.zero,
        width: fontSize * 0.95,
        height: fontSize * 0.22,
      ),
      Paint()..color = primaryColor.withValues(alpha: 0.55),
    );
    canvas.restore();

    final leftLabel =
        '${spec.title}  •  ${spec.angleDegrees.round()}°  •  ${spec.ratioLabel}  •  Nib ~${nw.round()}';
    _drawText(
      canvas: canvas,
      text: leftLabel,
      offset: Offset(rowLeft + fontSize * 1.4, headerY),
      fontSize: fontSize,
      color: textColor,
      maxWidth: (rowRight - rowLeft) * 0.68,
      align: .left,
    );

    final String rightLabel;
    if (pageGlyphs.isNotEmpty) {
      final range = pageGlyphs.length == 1
          ? pageGlyphs.first.letter
          : '${pageGlyphs.first.letter}–${pageGlyphs.last.letter}';
      rightLabel = 'Page ${pageIndex + 1}/$alphabetPageCount  ($range)';
    } else {
      rightLabel = 'Page ${pageIndex + 1}  •  Free Practice';
    }
    _drawText(
      canvas: canvas,
      text: rightLabel,
      offset: Offset(rowLeft + (rowRight - rowLeft) * 0.65, headerY),
      fontSize: fontSize,
      color: textColor,
      maxWidth: (rowRight - rowLeft) * 0.35,
      align: .right,
    );
  }

  static void _paintRowGuidelines({
    required Canvas canvas,
    required double rowLeft,
    required double rowRight,
    required double rowTop,
    required double nw,
    required CalligraphyScriptSpec spec,
    required Paint mainGuidePaint,
    required Paint baselinePaint,
    required Paint auxGuidePaint,
    required Paint ladderPaint,
    required bool preview,
  }) {
    final guideLeft = rowLeft + nw * 1.35;

    // Nib-width checkerboard ladder along the left margin of each row.
    final totalSteps = spec.totalNw.round();
    final halfW = nw * 0.5;
    for (int i = 0; i < totalSteps; i++) {
      final x = i.isEven ? rowLeft : rowLeft + halfW;
      canvas.drawRect(
        Rect.fromLTWH(x, rowTop + i * nw, halfW, nw),
        ladderPaint,
      );
    }

    if (spec.ascenderNw > 0) {
      // Lowercase: dashed ascender, solid waist, solid baseline, dashed descender.
      final ascenderY = rowTop;
      final waistY = rowTop + spec.waistNw * nw;
      final baselineY = rowTop + spec.baselineNw * nw;
      final descenderY = rowTop + spec.totalNw * nw;

      _drawDashedLine(
        canvas,
        Offset(guideLeft, ascenderY),
        Offset(rowRight, ascenderY),
        auxGuidePaint,
        dash: preview ? nw * 0.8 : nw * 0.55,
        gap: preview ? nw * 0.6 : nw * 0.45,
      );
      canvas.drawLine(
        Offset(guideLeft, waistY),
        Offset(rowRight, waistY),
        mainGuidePaint,
      );
      canvas.drawLine(
        Offset(guideLeft, baselineY),
        Offset(rowRight, baselineY),
        baselinePaint,
      );
      _drawDashedLine(
        canvas,
        Offset(guideLeft, descenderY),
        Offset(rowRight, descenderY),
        auxGuidePaint,
        dash: preview ? nw * 0.8 : nw * 0.55,
        gap: preview ? nw * 0.6 : nw * 0.45,
      );
    } else {
      // Uppercase: solid cap line, dashed midline, solid baseline.
      final capY = rowTop;
      final baselineY = rowTop + spec.baselineNw * nw;

      canvas.drawLine(
        Offset(guideLeft, capY),
        Offset(rowRight, capY),
        mainGuidePaint,
      );
      if (spec.midlineNw != null) {
        final midY = rowTop + spec.midlineNw! * nw;
        _drawDashedLine(
          canvas,
          Offset(guideLeft, midY),
          Offset(rowRight, midY),
          auxGuidePaint,
          dash: preview ? nw * 0.8 : nw * 0.55,
          gap: preview ? nw * 0.6 : nw * 0.45,
        );
      }
      canvas.drawLine(
        Offset(guideLeft, baselineY),
        Offset(rowRight, baselineY),
        baselinePaint,
      );
    }
  }

  static void _drawGlyph(
    Canvas canvas,
    Path glyphPath,
    double originX,
    double originY,
    double nw,
    Paint paint,
  ) {
    canvas.save();
    canvas.translate(originX, originY);
    canvas.scale(nw, nw);
    canvas.drawPath(glyphPath, paint);
    canvas.restore();
  }

  static void _paintStrokeArrows({
    required Canvas canvas,
    required CalligraphyGlyph glyph,
    required double originX,
    required double originY,
    required double nw,
    required Paint arrowPaint,
    required Color arrowColor,
  }) {
    final fontSize = clampDouble(nw * 0.68, 7.5, 16);

    for (int i = 0; i < glyph.strokes.length; i++) {
      final stroke = glyph.strokes[i];
      if (stroke.points.length < 2) continue;

      final p0 = stroke.points.first;
      // Pick a point slightly along the stroke so curved entries have a clear direction.
      var pDir = stroke.points[1];
      if ((pDir - p0).distance < 0.45 && stroke.points.length > 2) {
        pDir = stroke.points[2];
      }
      final rawDir = pDir - p0;
      final len = rawDir.distance;
      if (len < 1e-6) continue;
      final dir = Offset(rawDir.dx / len, rawDir.dy / len);

      // Screen-space clockwise perpendicular (+90° = right of travel).
      final perp = Offset(-dir.dy, dir.dx);

      // Offset arrow slightly beside the start of the stroke so it stays clear of ink.
      final sideOffset = perp * (stroke.arrowSide * 0.82);
      final tailNw = p0 + sideOffset + stroke.arrowShift - dir * 0.08;
      final arrowLenNw = min(1.05, max(0.65, len * 0.65));
      final tipNw = tailNw + dir * arrowLenNw;

      final tail = Offset(originX + tailNw.dx * nw, originY + tailNw.dy * nw);
      final tip = Offset(originX + tipNw.dx * nw, originY + tipNw.dy * nw);

      // Arrow shaft
      canvas.drawLine(tail, tip, arrowPaint);

      // Crisp V-arrowhead
      final headLen = nw * 0.30;
      final headHalfW = nw * 0.19;
      final headBase = Offset(
        tip.dx - dir.dx * headLen,
        tip.dy - dir.dy * headLen,
      );
      final leftWing = Offset(
        headBase.dx - perp.dx * headHalfW,
        headBase.dy - perp.dy * headHalfW,
      );
      final rightWing = Offset(
        headBase.dx + perp.dx * headHalfW,
        headBase.dy + perp.dy * headHalfW,
      );
      final headPath = Path()
        ..moveTo(leftWing.dx, leftWing.dy)
        ..lineTo(tip.dx, tip.dy)
        ..lineTo(rightWing.dx, rightWing.dy);
      canvas.drawPath(headPath, arrowPaint);

      // Stroke-order number positioned just behind the arrow tail.
      final numCenter = Offset(
        tail.dx - dir.dx * (fontSize * 0.58),
        tail.dy - dir.dy * (fontSize * 0.58),
      );
      _drawCenteredLabel(
        canvas: canvas,
        text: '${i + 1}',
        center: numCenter,
        fontSize: fontSize,
        color: arrowColor,
      );
    }
  }

  static void _drawDashedLine(
    Canvas canvas,
    Offset start,
    Offset end,
    Paint paint, {
    required double dash,
    required double gap,
  }) {
    final total = (end - start).distance;
    if (total <= 0) return;
    final dir = (end - start) / total;
    final step = dash + gap;
    for (double d = 0; d < total; d += step) {
      final segEnd = min(d + dash, total);
      canvas.drawLine(start + dir * d, start + dir * segEnd, paint);
    }
  }

  static void _drawText({
    required Canvas canvas,
    required String text,
    required Offset offset,
    required double fontSize,
    required Color color,
    required double maxWidth,
    required TextAlign align,
  }) {
    final builder =
        ui.ParagraphBuilder(
            ui.ParagraphStyle(
              textAlign: align,
              textDirection: .ltr,
              maxLines: 1,
            ),
          )
          ..pushStyle(
            ui.TextStyle(color: color, fontSize: fontSize, fontWeight: .w500),
          )
          ..addText(text);
    final paragraph = builder.build()
      ..layout(ui.ParagraphConstraints(width: max(1, maxWidth)));
    canvas.drawParagraph(paragraph, offset);
  }

  static void _drawCenteredLabel({
    required Canvas canvas,
    required String text,
    required Offset center,
    required double fontSize,
    required Color color,
  }) {
    final boxWidth = fontSize * 1.6;
    final builder =
        ui.ParagraphBuilder(
            ui.ParagraphStyle(
              textAlign: .center,
              textDirection: .ltr,
              maxLines: 1,
            ),
          )
          ..pushStyle(
            ui.TextStyle(color: color, fontSize: fontSize, fontWeight: .w700),
          )
          ..addText(text);
    final paragraph = builder.build()
      ..layout(ui.ParagraphConstraints(width: boxWidth));
    canvas.drawParagraph(
      paragraph,
      Offset(center.dx - boxWidth / 2, center.dy - paragraph.height / 2),
    );
  }

  static double clampDouble(double value, double minVal, double maxVal) {
    if (value < minVal) return minVal;
    if (value > maxVal) return maxVal;
    return value;
  }
}
