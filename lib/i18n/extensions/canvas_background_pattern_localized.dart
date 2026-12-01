import 'package:saber/i18n/strings.g.dart';
import 'package:sbn/canvas_background_pattern.dart';

extension CanvasBackgroundPatternLocalized on CanvasBackgroundPattern {
  String get localizedName => switch (this) {
    .none => t.editor.menu.bgPatterns.none,
    .collegeLtr => t.editor.menu.bgPatterns.college,
    .collegeRtl => t.editor.menu.bgPatterns.collegeRtl,
    .lined => t.editor.menu.bgPatterns.lined,
    .grid => t.editor.menu.bgPatterns.grid,
    .dots => t.editor.menu.bgPatterns.dots,
    .staffs => t.editor.menu.bgPatterns.staffs,
    .tablature => t.editor.menu.bgPatterns.tablature,
    .cornell => t.editor.menu.bgPatterns.cornell,
    .calligraphyRomanUpper => t.editor.menu.bgPatterns.calligraphyRomanUpper,
    .calligraphyRomanLower => t.editor.menu.bgPatterns.calligraphyRomanLower,
    .calligraphyGothicUpper => t.editor.menu.bgPatterns.calligraphyGothicUpper,
    .calligraphyGothicLower => t.editor.menu.bgPatterns.calligraphyGothicLower,
  };
}
