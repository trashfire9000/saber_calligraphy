import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:saber/components/canvas/_calligraphy_practice_painter.dart';
import 'package:saber/components/canvas/_canvas_background_painter.dart';
import 'package:saber/i18n/extensions/canvas_background_pattern_localized.dart';
import 'package:sbn/canvas_background_pattern.dart';

void main() {
  const calligraphyPatterns = [
    CanvasBackgroundPattern.calligraphyRomanUpper,
    CanvasBackgroundPattern.calligraphyRomanLower,
    CanvasBackgroundPattern.calligraphyGothicUpper,
    CanvasBackgroundPattern.calligraphyGothicLower,
  ];

  group('Calligraphy practice background patterns:', () {
    test(
      'All 4 calligraphy patterns are registered, serialized & localized',
      () {
        for (final pattern in calligraphyPatterns) {
          expect(pattern.isCalligraphy, isTrue);
          expect(
            CanvasBackgroundPattern.fromName(pattern.name),
            equals(pattern),
          );
          expect(pattern.localizedName, isNotEmpty);
        }
        expect(CanvasBackgroundPattern.none.isCalligraphy, isFalse);
        expect(CanvasBackgroundPattern.lined.isCalligraphy, isFalse);
      },
    );

    test('Each script defines all 26 ordered letters with valid strokes', () {
      const upperExpected = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
      const lowerExpected = 'abcdefghijklmnopqrstuvwxyz';

      for (final pattern in calligraphyPatterns) {
        final spec = CalligraphyPracticePainter.specForPattern(pattern);
        expect(spec, isNotNull);
        expect(spec!.glyphs, hasLength(26));

        final expectedLetters =
            pattern == .calligraphyRomanUpper ||
                pattern == .calligraphyGothicUpper
            ? upperExpected
            : lowerExpected;

        final actualLetters = spec.glyphs.map((g) => g.letter).join();
        expect(actualLetters, equals(expectedLetters));

        for (final glyph in spec.glyphs) {
          expect(glyph.widthNw, greaterThan(1.5));
          expect(glyph.strokes, isNotEmpty);
          for (final stroke in glyph.strokes) {
            expect(stroke.points.length, greaterThanOrEqualTo(2));
            for (final pt in stroke.points) {
              expect(pt.dx.isFinite && pt.dy.isFinite, isTrue);
              expect(pt.dx, inInclusiveRange(-0.5, glyph.widthNw + 1.0));
              expect(pt.dy, inInclusiveRange(-0.5, spec.totalNw + 0.5));
            }
          }
        }
      }
    });

    test('Nib angles and nib-width ratios match Roman & Gothic standards', () {
      final romanUpper = CalligraphyPracticePainter.specForPattern(
        .calligraphyRomanUpper,
      )!;
      expect(romanUpper.angleDegrees, equals(30));
      expect(romanUpper.totalNw, equals(7));

      final romanLower = CalligraphyPracticePainter.specForPattern(
        .calligraphyRomanLower,
      )!;
      expect(romanLower.angleDegrees, equals(30));
      expect(romanLower.ascenderNw, equals(2));
      expect(romanLower.xHeightNw, equals(4));
      expect(romanLower.descenderNw, equals(2));

      final gothicUpper = CalligraphyPracticePainter.specForPattern(
        .calligraphyGothicUpper,
      )!;
      expect(gothicUpper.angleDegrees, equals(45));
      expect(gothicUpper.totalNw, equals(7));

      final gothicLower = CalligraphyPracticePainter.specForPattern(
        .calligraphyGothicLower,
      )!;
      expect(gothicLower.angleDegrees, equals(45));
      expect(gothicLower.ascenderNw, equals(2));
      expect(gothicLower.xHeightNw, equals(5));
      expect(gothicLower.descenderNw, equals(2));
    });

    test(
      'Pagination splits 26 letters across 4 pages (7, 7, 7, 5) then blank',
      () {
        final spec = CalligraphyPracticePainter.specForPattern(
          .calligraphyRomanUpper,
        )!;
        expect(
          CalligraphyPracticePainter.glyphsForPage(
            spec,
            0,
          ).map((g) => g.letter),
          equals(['A', 'B', 'C', 'D', 'E', 'F', 'G']),
        );
        expect(
          CalligraphyPracticePainter.glyphsForPage(
            spec,
            1,
          ).map((g) => g.letter),
          equals(['H', 'I', 'J', 'K', 'L', 'M', 'N']),
        );
        expect(
          CalligraphyPracticePainter.glyphsForPage(
            spec,
            2,
          ).map((g) => g.letter),
          equals(['O', 'P', 'Q', 'R', 'S', 'T', 'U']),
        );
        expect(
          CalligraphyPracticePainter.glyphsForPage(
            spec,
            3,
          ).map((g) => g.letter),
          equals(['V', 'W', 'X', 'Y', 'Z']),
        );
        expect(CalligraphyPracticePainter.glyphsForPage(spec, 4), isEmpty);
      },
    );

    test(
      'computeSheetRect preserves exact 3:4 aspect ratio inside any page',
      () {
        // Exact 3:4 page
        final exact = CalligraphyPracticePainter.computeSheetRect(
          const Size(900, 1200),
        );
        expect(exact, equals(const Rect.fromLTWH(0, 0, 900, 1200)));

        // Saber default 1000x1400 page (taller than 3:4)
        final tall = CalligraphyPracticePainter.computeSheetRect(
          const Size(1000, 1400),
        );
        expect(tall.width, closeTo(1000, 0.01));
        expect(tall.height, closeTo(1333.333, 0.01));
        expect(tall.width / tall.height, closeTo(0.75, 1e-6));

        // Square 1000x1000 page (wider than 3:4)
        final wide = CalligraphyPracticePainter.computeSheetRect(
          const Size(1000, 1000),
        );
        expect(wide.width, closeTo(750, 0.01));
        expect(wide.height, closeTo(1000, 0.01));
        expect(wide.width / wide.height, closeTo(0.75, 1e-6));
      },
    );

    test(
      'CanvasBackgroundPainter renders all 4 scripts across pages & preview',
      () {
        for (final pattern in calligraphyPatterns) {
          for (final pageIndex in [0, 1, 2, 3, 4]) {
            for (final preview in [false, true]) {
              final recorder = ui.PictureRecorder();
              final canvas = Canvas(recorder);
              final painter = CanvasBackgroundPainter(
                invert: false,
                backgroundColor: Colors.white,
                backgroundPattern: pattern,
                lineHeight: 40,
                lineThickness: 3,
                preview: preview,
                pageIndex: pageIndex,
              );
              painter.paint(canvas, const Size(1000, 1400));
              final picture = recorder.endRecording();
              picture.dispose();
            }
          }
        }
      },
    );
  });
}
