import 'dart:math';

import 'package:fixnum/fixnum.dart';
import 'package:material_ui/material_ui.dart';
import 'package:perfect_freehand/perfect_freehand.dart';
import 'package:saber/components/canvas/_stroke.dart';
import 'package:saber/data/extensions/point_extensions.dart';
import 'package:sbn/has_size.dart';
import 'package:sbn/tool_id.dart';

/// A stroke produced by a calligraphy pen.
///
/// The brush shape is a high aspect ratio rectangle with:
/// - Adjustable width ([options.size]), which remains fixed while in use.
/// - Fixed small height ([nibHeight], defaults to 2.5 pixels).
/// - Adjustable [angle] (in radians), which remains fixed while in use.
///
/// The stroke is rendered as a single unified closed outline formed by
/// reconstructing a smooth Centripetal Catmull-Rom centerline from the input
/// points and sweeping the fixed-angle chisel nib continuously along it.
class CalligraphyStroke extends Stroke {
  new({
    required super.color,
    super.pressureEnabled = false,
    required super.options,
    required super.pageIndex,
    required super.page,
    super.toolId = ToolId.calligraphyPen,
    required this.angle,
    this.nibHeight = defaultNibHeight,
  }) {
    options.simulatePressure = false;
  }

  /// Default small height for the rectangular nib (in pixels).
  static const defaultNibHeight = 2.5;

  /// Default angle (45 degrees in radians).
  static const defaultAngle = 45 * pi / 180;

  /// The fixed angle of the calligraphy nib, in radians.
  double angle;

  /// The fixed height of the rectangular nib, in pixels.
  final double nibHeight;

  /// Line width (the long dimension of the rectangular nib).
  double get width => options.size;
  set width(double value) {
    options.size = value;
    markPolygonNeedsUpdating();
  }

  factory fromJson(
    Map<String, dynamic> json, {
    required int fileVersion,
    required int pageIndex,
    required HasSize page,
  }) {
    assert(
      json['shape'] == 'calligraphy' || json['ty'] == ToolId.calligraphyPen.id,
    );
    assert(json['i'] == pageIndex || json['i'] == null);

    final Color color;
    switch (json['c']) {
      case (final int value):
        color = Color(value);
      case (final Int64 value):
        color = Color(value.toInt());
      case null:
        color = Stroke.defaultColor;
      default:
        throw Exception(
          'Invalid color value: (${json['c'].runtimeType}) ${json['c']}',
        );
    }

    final double strokeAngle = (json['ca'] as num?)?.toDouble() ?? defaultAngle;
    final double height = (json['nh'] as num?)?.toDouble() ?? defaultNibHeight;

    final offset = Offset(json['ox'] ?? 0, json['oy'] ?? 0);
    final pointsJson = (json['p'] as List<dynamic>?) ?? [];
    final Iterable<PointVector> points;
    if (fileVersion >= 13) {
      points = pointsJson.map(
        (point) => PointExtensions.fromBsonBinary(json: point, offset: offset),
      );
    } else {
      points = pointsJson.map(
        // ignore: deprecated_member_use_from_same_package
        (point) => PointExtensions.fromJson(
          json: Map<String, dynamic>.from(point),
          offset: offset,
        ),
      );
    }

    final stroke = CalligraphyStroke(
      color: color,
      pressureEnabled: false,
      options: StrokeOptions.fromJson(json)
        ..isComplete = true
        ..simulatePressure = false,
      pageIndex: pageIndex,
      page: page,
      toolId: ToolId.calligraphyPen,
      angle: strokeAngle,
      nibHeight: height,
    );
    stroke.points.addAll(points);
    return stroke;
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'shape': 'calligraphy',
      'ca': angle,
      'nh': nibHeight,
      'p': points
          .where((point) => point.isFinite)
          .map((PointVector point) => point.toBsonBinary())
          .toList(),
      'i': pageIndex,
      'ty': toolId.id,
      'pe': false,
      'c': color.toARGB32(),
    }..addAll(options.toJson());
  }

  @override
  void optimisePoints({double thresholdMultiplier = 0.1}) {
    if (points.length <= 3) return;

    final minDistance = options.size * thresholdMultiplier;
    final minDistSq = minDistance * minDistance;

    for (int i = 1; i < points.length - 1; i++) {
      final point = points[i];
      final prev = points[i - 1];
      final next = points[i + 1];

      if (prev.distanceSquaredTo(point) < minDistSq &&
          point.distanceSquaredTo(next) < minDistSq) {
        points.removeAt(i);
        i--;
      }
    }
  }

  /// Calculates the 4 corner offsets of the rectangular nib centered at origin.
  ///
  /// Corners are returned in clockwise order in screen coordinates (where +y
  /// increases downwards; equivalently counter-clockwise in standard math
  /// coordinates):
  /// - `delta0`: (+w_h, +h_h) in rotated frame
  /// - `delta1`: (-w_h, +h_h) in rotated frame
  /// - `delta2`: (-w_h, -h_h) in rotated frame (-delta0)
  /// - `delta3`: (+w_h, -h_h) in rotated frame (-delta1)
  static List<Offset> computeCornerOffsets({
    required double width,
    required double height,
    required double angle,
  }) {
    final halfW = width / 2;
    final halfH = height / 2;
    final cosA = cos(angle);
    final sinA = sin(angle);

    // Direction along nib width (tilted up-right in screen coordinates where y increases downwards)
    final wx = halfW * cosA;
    final wy = -halfW * sinA;
    // Direction along nib height (perpendicular to width, 90 degrees CW in screen coordinates)
    final hx = halfH * sinA;
    final hy = halfH * cosA;

    return [
      Offset(wx + hx, wy + hy),
      Offset(-wx + hx, -wy + hy),
      Offset(-wx - hx, -wy - hy),
      Offset(wx - hx, wy - hy),
    ];
  }

  /// Finds the index of the nib corner with maximum projection along the
  /// screen-space clockwise normal `n = (-d.dy, d.dx)`.
  ///
  /// On ties (movement parallel to a nib axis), picks the trailing corner
  /// (smaller projection along [d]) so results are deterministic.
  static int _findSupportCorner(Offset d, List<Offset> deltas) {
    final nx = -d.dy;
    final ny = d.dx;

    int kMax = 0;
    double maxDotN = deltas[0].dx * nx + deltas[0].dy * ny;
    double bestDotD = deltas[0].dx * d.dx + deltas[0].dy * d.dy;
    const eps = 1e-9;

    for (int k = 1; k < 4; k++) {
      final dotN = deltas[k].dx * nx + deltas[k].dy * ny;
      final dotD = deltas[k].dx * d.dx + deltas[k].dy * d.dy;
      if (dotN > maxDotN + eps ||
          ((dotN - maxDotN).abs() <= eps && dotD < bestDotD)) {
        maxDotN = dotN;
        bestDotD = dotD;
        kMax = k;
      }
    }
    return kMax;
  }

  /// Computes the convex swept polygon between two consecutive points [pA] and [pB].
  static List<Offset> computeStepPolygon(
    Offset pA,
    Offset pB,
    List<Offset> deltas,
  ) {
    final d = pB - pA;
    if (d.dx == 0 && d.dy == 0) {
      return [
        pA + deltas[0],
        pA + deltas[1],
        pA + deltas[2],
        pA + deltas[3],
      ];
    }

    // In screen coordinates (+y down), `deltas` is clockwise and `n = (-dy, dx)`
    // is 90° clockwise from `d`. Therefore:
    // - `(kMax + 3) % 4` (CCW from kMax) is the leading (+d) corner.
    // - `(kMax + 1) % 4` (CW from kMax) is the trailing (-d) corner.
    final kMax = _findSupportCorner(d, deltas);
    final kMin = (kMax + 2) % 4;
    final kLead = (kMax + 3) % 4;
    final kTrail = (kMax + 1) % 4;

    return [
      pA + deltas[kMax],
      pB + deltas[kMax],
      pB + deltas[kLead],
      pB + deltas[kMin],
      pA + deltas[kMin],
      pA + deltas[kTrail],
    ];
  }

  /// Reconstructs a smooth centerline from raw input points.
  ///
  /// 1. Removes near-duplicate samples closer than [minSpacing].
  /// 2. Gently suppresses micro-jitter on closely spaced interior points while
  ///    leaving sparse fast strokes and sharp corners untouched.
  /// 3. Splits at sharp hairpin corners (> ~120° turns) so intentional corners
  ///    stay crisp without spline overshoot.
  /// 4. Interpolates each smooth chain with a Centripetal Catmull-Rom spline
  ///    (alpha = 0.5) subdivided to at most [maxStep] pixels per curve span.
  static List<Offset> buildSmoothCenterline(
    List<Offset> rawPoints, {
    double maxStep = 2.5,
    double minSpacing = 1.5,
    int maxSubdivisionsPerSpan = 32,
  }) {
    if (rawPoints.isEmpty) return const [];
    if (rawPoints.length == 1) return [rawPoints.first];

    // 1. Deduplicate / filter micro-steps while keeping exact endpoints.
    final minSpacingSq = minSpacing * minSpacing;
    final filtered = <Offset>[rawPoints.first];
    for (int i = 1; i < rawPoints.length - 1; i++) {
      final p = rawPoints[i];
      if ((p - filtered.last).distanceSquared >= minSpacingSq) {
        filtered.add(p);
      }
    }
    final lastRaw = rawPoints.last;
    if ((lastRaw - filtered.last).distanceSquared < 1e-6) {
      if (filtered.length > 1) {
        filtered[filtered.length - 1] = lastRaw;
      }
    } else if (filtered.length == 1 && (lastRaw - filtered.first).distance < 0.5) {
      return [filtered.first];
    } else {
      filtered.add(lastRaw);
    }

    if (filtered.length <= 1) return filtered;

    // 2. Distance-adaptive micro-jitter smoothing for dense slow input.
    final control = List<Offset>.of(filtered);
    if (filtered.length >= 3) {
      for (int i = 1; i < filtered.length - 1; i++) {
        final v1 = filtered[i] - filtered[i - 1];
        final v2 = filtered[i + 1] - filtered[i];
        final len1 = v1.distance;
        final len2 = v2.distance;
        if (len1 < 1e-6 || len2 < 1e-6) continue;

        final maxSeg = max(len1, len2);
        if (maxSeg >= 12.0) continue;

        final cosAngle = (v1.dx * v2.dx + v1.dy * v2.dy) / (len1 * len2);
        if (cosAngle <= 0.25) continue;

        final weight = 0.25 * (1.0 - maxSeg / 12.0);
        control[i] =
            filtered[i] * (1.0 - 2.0 * weight) +
            (filtered[i - 1] + filtered[i + 1]) * weight;
      }
    }

    // 3. Split into smooth chains at sharp hairpin corners (> ~120°).
    final chains = <List<Offset>>[];
    var currentChain = <Offset>[control.first];
    for (int i = 1; i < control.length - 1; i++) {
      currentChain.add(control[i]);
      final v1 = control[i] - control[i - 1];
      final v2 = control[i + 1] - control[i];
      final len1 = v1.distance;
      final len2 = v2.distance;
      if (len1 > 1e-6 && len2 > 1e-6) {
        final cosAngle = (v1.dx * v2.dx + v1.dy * v2.dy) / (len1 * len2);
        if (cosAngle < -0.5) {
          chains.add(currentChain);
          currentChain = <Offset>[control[i]];
        }
      }
    }
    currentChain.add(control.last);
    chains.add(currentChain);

    // 4. Interpolate each chain with Centripetal Catmull-Rom.
    final result = <Offset>[control.first];
    final maxStraightStep = max(maxStep * 4, 12.0);

    for (final chain in chains) {
      if (chain.length < 2) continue;

      if (chain.length == 2) {
        final a = chain[0];
        final b = chain[1];
        final dist = (b - a).distance;
        final steps = (dist / maxStraightStep).ceil().clamp(
          1,
          maxSubdivisionsPerSpan,
        );
        for (int s = 1; s <= steps; s++) {
          final u = s / steps;
          result.add(Offset.lerp(a, b, u)!);
        }
        continue;
      }

      final m = chain.length;
      for (int i = 0; i < m - 1; i++) {
        final p0 = i > 0 ? chain[i - 1] : chain[0] * 2 - chain[1];
        final p1 = chain[i];
        final p2 = chain[i + 1];
        final p3 = i + 2 < m ? chain[i + 2] : chain[m - 1] * 2 - chain[m - 2];

        final dist = (p2 - p1).distance;
        if (dist < 1e-6) continue;

        final steps = (dist / maxStep).ceil().clamp(1, maxSubdivisionsPerSpan);
        for (int s = 1; s <= steps; s++) {
          final u = s / steps;
          result.add(
            s == steps ? p2 : _catmullRomPoint(p0, p1, p2, p3, u),
          );
        }
      }
    }

    return result;
  }

  /// Evaluates a Centripetal Catmull-Rom spline (alpha = 0.5) between [p1] and
  /// [p2] at normalized parameter [u] in [0, 1].
  static Offset _catmullRomPoint(
    Offset p0,
    Offset p1,
    Offset p2,
    Offset p3,
    double u,
  ) {
    final d12 = sqrt((p2 - p1).distance);
    if (d12 < 1e-6) return Offset.lerp(p1, p2, u)!;

    var d01 = sqrt((p1 - p0).distance);
    var d23 = sqrt((p3 - p2).distance);
    if (d01 < 1e-6) d01 = d12;
    if (d23 < 1e-6) d23 = d12;

    const t0 = 0.0;
    final t1 = d01;
    final t2 = t1 + d12;
    final t3 = t2 + d23;

    final t = t1 + u * (t2 - t1);

    final a1 = p0 * ((t1 - t) / (t1 - t0)) + p1 * ((t - t0) / (t1 - t0));
    final a2 = p1 * ((t2 - t) / (t2 - t1)) + p2 * ((t - t1) / (t2 - t1));
    final a3 = p2 * ((t3 - t) / (t3 - t2)) + p3 * ((t - t2) / (t3 - t2));

    final b1 = a1 * ((t2 - t) / (t2 - t0)) + a2 * ((t - t0) / (t2 - t0));
    final b2 = a2 * ((t3 - t) / (t3 - t1)) + a3 * ((t - t1) / (t3 - t1));

    return b1 * ((t2 - t) / (t2 - t1)) + b2 * ((t - t1) / (t2 - t1));
  }

  /// Sweeps the rectangular nib defined by [deltas] continuously along
  /// [centerline] and returns a single unified closed outline polygon.
  static List<Offset> sweepNibAlongCenterline(
    List<Offset> centerline,
    List<Offset> deltas,
  ) {
    if (centerline.isEmpty) return const [];
    if (centerline.length == 1) {
      final p0 = centerline.first;
      return [
        p0 + deltas[0],
        p0 + deltas[1],
        p0 + deltas[2],
        p0 + deltas[3],
      ];
    }

    // Collect valid non-zero segments along the centerline.
    final segments = <_SweepSegment>[];
    for (int i = 0; i < centerline.length - 1; i++) {
      final pA = centerline[i];
      final pB = centerline[i + 1];
      final d = pB - pA;
      if (d.distanceSquared < 1e-12) continue;
      final kMax = _findSupportCorner(d, deltas);
      segments.add((pA: pA, pB: pB, d: d, kMax: kMax, kMin: (kMax + 2) % 4));
    }

    if (segments.isEmpty) {
      final p0 = centerline.first;
      return [
        p0 + deltas[0],
        p0 + deltas[1],
        p0 + deltas[2],
        p0 + deltas[3],
      ];
    }

    final first = segments.first;
    final last = segments.last;

    final posSide = <Offset>[first.pA + deltas[first.kMax]];
    final negSide = <Offset>[first.pA + deltas[first.kMin]];

    for (int i = 0; i < segments.length - 1; i++) {
      final prev = segments[i];
      final curr = segments[i + 1];
      final joint = prev.pB;

      posSide.add(joint + deltas[prev.kMax]);
      negSide.add(joint + deltas[prev.kMin]);

      if (curr.kMax != prev.kMax) {
        final cross = prev.d.dx * curr.d.dy - prev.d.dy * curr.d.dx;
        final dot = prev.d.dx * curr.d.dx + prev.d.dy * curr.d.dy;

        final int posStep;
        final int negStep;
        if (cross > 1e-9) {
          // Clockwise turn in screen coords: both normals rotate CW (+1).
          posStep = 1;
          negStep = 1;
        } else if (cross < -1e-9) {
          // Counter-clockwise turn in screen coords: both normals rotate CCW (+3).
          posStep = 3;
          negStep = 3;
        } else if (dot < 0) {
          // 180° reversal: wrap both sides around the leading corner of `prev`.
          posStep = 3;
          negStep = 1;
        } else {
          // Nearly collinear: pick the 1-step transition.
          posStep = (prev.kMax + 1) % 4 == curr.kMax ? 1 : 3;
          negStep = posStep;
        }

        var k = prev.kMax;
        while (k != curr.kMax) {
          k = (k + posStep) % 4;
          posSide.add(joint + deltas[k]);
        }

        var km = prev.kMin;
        while (km != curr.kMin) {
          km = (km + negStep) % 4;
          negSide.add(joint + deltas[km]);
        }
      }
    }

    posSide.add(last.pB + deltas[last.kMax]);
    negSide.add(last.pB + deltas[last.kMin]);

    // End cap at last.pB: CCW from kMax to kMin through leading corner (kMax + 3) % 4.
    final endCap = last.pB + deltas[(last.kMax + 3) % 4];
    // Start cap at first.pA: CCW from kMin to kMax through trailing corner (kMax + 1) % 4.
    final startCap = first.pA + deltas[(first.kMax + 1) % 4];

    final combined = <Offset>[
      ...posSide,
      endCap,
      ...negSide.reversed,
      startCap,
    ];

    // Deduplicate consecutive near-identical vertices.
    final cleaned = <Offset>[combined.first];
    for (int i = 1; i < combined.length; i++) {
      if ((combined[i] - cleaned.last).distanceSquared > 1e-9) {
        cleaned.add(combined[i]);
      }
    }
    if (cleaned.length > 1 &&
        (cleaned.last - cleaned.first).distanceSquared <= 1e-9) {
      cleaned.removeLast();
    }
    return cleaned;
  }

  @override
  List<Offset> getPolygon({required StrokeQuality quality}) {
    if (points.isEmpty) return const [];

    final deltas = computeCornerOffsets(
      width: options.size,
      height: nibHeight,
      angle: angle,
    );

    final isHighQuality = quality.N <= 1;
    final sampledPoints = isHighQuality
        ? points
        : Stroke.skipPoints(points, quality.N);

    final rawOffsets = <Offset>[
      for (final p in sampledPoints)
        if (p.isFinite) Offset(p.dx, p.dy),
    ];
    if (rawOffsets.isEmpty) return const [];

    final centerline = buildSmoothCenterline(
      rawOffsets,
      maxStep: isHighQuality ? 2.5 : 10.0,
      minSpacing: isHighQuality ? 1.5 : 3.0,
      maxSubdivisionsPerSpan: isHighQuality ? 32 : 8,
    );

    return sweepNibAlongCenterline(centerline, deltas);
  }

  @override
  Path getPath(List<Offset> polygon, {bool smooth = true}) {
    if (polygon.isEmpty) return Path();
    return Path()..addPolygon(polygon, true);
  }

  @override
  String toSvgPath() {
    final polygon = highQualityPolygon;
    if (polygon.isEmpty) return '';

    String toSvgPoint(Offset point) {
      return '${point.dx} ${page.size.height - point.dy}';
    }

    final svgPoints = polygon
        .where((offset) => offset.isFinite)
        .map(toSvgPoint);
    return svgPoints.isNotEmpty ? 'M${svgPoints.join('L')}Z' : '';
  }

  @override
  double get maxY {
    if (points.isEmpty) return 0;
    final halfBound = max(options.size, nibHeight);
    return points.map((point) => point.y).reduce(max) + halfBound;
  }

  @override
  CalligraphyStroke copy() => CalligraphyStroke(
    color: color,
    pressureEnabled: pressureEnabled,
    options: options.copyWith(),
    pageIndex: pageIndex,
    page: page,
    toolId: toolId,
    angle: angle,
    nibHeight: nibHeight,
  )..points.addAll(points);
}

typedef _SweepSegment = ({
  Offset pA,
  Offset pB,
  Offset d,
  int kMax,
  int kMin,
});
