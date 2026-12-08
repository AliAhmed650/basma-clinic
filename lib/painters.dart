import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'scene.dart';

Paint _h(Rect r, List<Color> cols, List<double> stops) => Paint()
  ..shader = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: cols,
    stops: stops,
  ).createShader(r);

const _metalCols = [
  Color(0xFF6C7983),
  Color(0xFFF7F9FA),
  Color(0xFFA7B3BB),
  Color(0xFF5F6C76)
];
const _metalStops = [0.0, .3, .62, 1.0];

/// الغرسة العائمة في الهيرو
class ScrewView extends StatefulWidget {
  const ScrewView({super.key});
  @override
  State<ScrewView> createState() => _ScrewViewState();
}

class _ScrewViewState extends State<ScrewView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 3000))
    ..repeat(reverse: true);
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 200 / 260,
      child: CustomPaint(painter: _ScrewPainter(_c)),
    );
  }
}

class _ScrewPainter extends CustomPainter {
  final Animation<double> t;
  _ScrewPainter(this.t) : super(repaint: t);

  @override
  void paint(Canvas canvas, Size size) {
    final k = Curves.easeInOut.transform(t.value);
    canvas.save();
    canvas.scale(size.width / 200, size.height / 260);
    // ظل
    final sh = Rect.fromCenter(center: const Offset(100, 236), width: 124, height: 18);
    canvas.drawOval(
        sh,
        Paint()
          ..shader = RadialGradient(colors: [
            const Color(0xFF0A2B44).withOpacity(.28 - .08 * k),
            const Color(0x000A2B44)
          ]).createShader(sh));
    canvas.drawLine(const Offset(40, 236), const Offset(160, 236),
        Paint()..color = const Color(0xFFB9CBD6));
    // الغرسة
    canvas.translate(100, 48 - 10 * k);
    canvas.rotate((-10 + 1.5 * k) * math.pi / 180);
    final body = Path()
      ..moveTo(-30, 0)
      ..lineTo(30, 0)
      ..lineTo(28, 128)
      ..quadraticBezierTo(26, 160, 0, 172)
      ..quadraticBezierTo(-26, 160, -28, 128)
      ..close();
    canvas.drawPath(body, _h(const Rect.fromLTWH(-30, 0, 60, 172), _metalCols, _metalStops));
    canvas.save();
    canvas.clipPath(body);
    for (double y = 14; y < 150; y += 11) {
      final hw = 34 - math.max(0, y - 100) * .3;
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(-hw, y, hw * 2, 6), const Radius.circular(3)),
          Paint()..color = const Color(0x80FFFFFF));
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(-hw, y + 5, hw * 2, 3), const Radius.circular(1.5)),
          Paint()..color = const Color(0x474B5862));
    }
    canvas.restore();
    canvas.drawPath(
        body,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = const Color(0xFF5C6972));
    final top = Rect.fromCenter(center: Offset.zero, width: 60, height: 16);
    canvas.drawOval(top, Paint()..color = const Color(0xFFDFE6EA));
    canvas.drawOval(
        top,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = const Color(0xFF6A767F));
    canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: 28, height: 7.2),
        Paint()..color = const Color(0xFF59656E));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// رسم أجزاء الزراعة الثلاثة مع خطوط التوضيح
class AnatomyPainter extends CustomPainter {
  final int hl; // 0 = لا شيء
  AnatomyPainter(this.hl);

  double _a(int p) => (hl == 0 || hl == p) ? 1.0 : .45;

  void _g(Canvas c, double a, VoidCallback f) {
    if (a >= .99) {
      f();
      return;
    }
    c.saveLayer(null, Paint()..color = Color.fromRGBO(0, 0, 0, a));
    f();
    c.restore();
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 300, size.height / 345);
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            const Rect.fromLTWH(30, 152, 240, 18), const Radius.circular(9)),
        Paint()..color = const Color(0xD9F2C4C8));

    // الغرسة
    _g(canvas, _a(3), () {
      canvas.save();
      canvas.translate(150, 166);
      final body = Path()
        ..moveTo(-30, 0)
        ..lineTo(30, 0)
        ..lineTo(28, 118)
        ..quadraticBezierTo(26, 150, 0, 160)
        ..quadraticBezierTo(-26, 150, -28, 118)
        ..close();
      canvas.drawPath(body, _h(const Rect.fromLTWH(-30, 0, 60, 160), _metalCols, _metalStops));
      canvas.save();
      canvas.clipPath(body);
      for (double y = 10; y < 140; y += 12) {
        canvas.drawRRect(
            RRect.fromRectAndRadius(
                Rect.fromLTWH(-34, y, 68, 6), const Radius.circular(3)),
            Paint()..color = const Color(0x80FFFFFF));
        canvas.drawRect(Rect.fromLTWH(-34, y + 5, 68, 3),
            Paint()..color = const Color(0x404B5862));
      }
      canvas.restore();
      canvas.restore();
    });

    // الدعامة
    _g(canvas, _a(2), () {
      final p = Path()
        ..moveTo(130, 168)
        ..lineTo(135, 120)
        ..quadraticBezierTo(150, 112, 165, 120)
        ..lineTo(170, 168)
        ..close();
      canvas.drawPath(p, _h(const Rect.fromLTWH(130, 112, 40, 56), _metalCols, _metalStops));
      canvas.drawPath(
          p,
          Paint()
            ..style = PaintingStyle.stroke
            ..color = const Color(0xFF6A767F));
    });

    // التاج
    _g(canvas, _a(1), () {
      canvas.save();
      canvas.translate(150, 134);
      final p = Path()
        ..moveTo(-52, 0)
        ..cubicTo(-58, -30, -58, -56, -40, -70)
        ..cubicTo(-26, -80, -10, -76, 0, -70)
        ..cubicTo(10, -76, 26, -80, 40, -70)
        ..cubicTo(58, -56, 58, -30, 52, 0)
        ..quadraticBezierTo(0, 10, -52, 0)
        ..close();
      canvas.drawPath(
          p,
          Paint()
            ..shader = const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.white, Color(0xFFE6E0D4)])
                .createShader(const Rect.fromLTWH(-58, -80, 116, 90)));
      canvas.drawPath(
          p,
          Paint()
            ..style = PaintingStyle.stroke
            ..color = const Color(0xFFCFC6B4));
      canvas.drawPath(
          Path()
            ..moveTo(-30, -48)
            ..quadraticBezierTo(-20, -64, -8, -56),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5
            ..strokeCap = StrokeCap.round
            ..color = const Color(0xE6FFFFFF));
      canvas.restore();
    });

    // خطوط التوضيح
    final lp = Paint()
      ..color = const Color(0xFF8AA0AD)
      ..strokeWidth = 1;
    final dp = Paint()..color = const Color(0xFF0C2A43);
    canvas.drawLine(const Offset(196, 92), const Offset(300, 92), lp);
    canvas.drawLine(const Offset(168, 150), const Offset(0, 150), lp);
    canvas.drawLine(const Offset(180, 250), const Offset(300, 250), lp);
    canvas.drawCircle(const Offset(196, 92), 2.6, dp);
    canvas.drawCircle(const Offset(168, 150), 2.6, dp);
    canvas.drawCircle(const Offset(180, 250), 2.6, dp);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant AnatomyPainter old) => old.hl != hl;
}

/// صورة رمزية للطبيب (رسم بسيط)
class AvatarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 128, size.height / 128);
    canvas.drawRect(const Rect.fromLTWH(0, 0, 128, 128),
        Paint()..color = const Color(0xFFCFE1EE));
    canvas.drawPath(
        Path()
          ..moveTo(14, 128)
          ..cubicTo(18, 102, 36, 90, 64, 90)
          ..cubicTo(92, 90, 110, 102, 114, 128)
          ..close(),
        Paint()..color = Colors.white);
    canvas.drawPath(
        Path()
          ..moveTo(52, 92)
          ..lineTo(64, 114)
          ..lineTo(76, 92)
          ..close(),
        Paint()..color = const Color(0xFF0C2A43));
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            const Rect.fromLTWH(55, 70, 18, 22), const Radius.circular(8)),
        Paint()..color = const Color(0xFFD9A681));
    canvas.drawOval(Rect.fromCenter(center: const Offset(64, 54), width: 48, height: 56),
        Paint()..color = const Color(0xFFE2B48E));
    canvas.drawPath(
        Path()
          ..moveTo(39, 52)
          ..cubicTo(36, 26, 53, 18, 67, 19)
          ..cubicTo(83, 20, 91, 33, 89, 52)
          ..cubicTo(86, 42, 81, 37, 75, 35)
          ..cubicTo(66, 39, 51, 38, 39, 52)
          ..close(),
        Paint()..color = const Color(0xFF1D1A1A));
    canvas.drawCircle(const Offset(55, 56), 2, Paint()..color = const Color(0xFF2B2220));
    canvas.drawCircle(const Offset(73, 56), 2, Paint()..color = const Color(0xFF2B2220));
    canvas.drawPath(
        Path()
          ..moveTo(57, 70)
          ..quadraticBezierTo(64, 75, 71, 70),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round
          ..color = const Color(0xFF9C5F4B));
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// خارطة الطريق: مسار متعرج مع نقاط
class RoadPainter extends CustomPainter {
  final double frac; // 0..1 مقدار المسار المرسوم
  final int active;
  RoadPainter(this.frac, this.active);

  static const ys = [120.0, 52.0, 140.0, 62.0, 128.0, 50.0];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 1000, size.height / 190);
    final pts = <Offset>[];
    for (var i = 0; i < 6; i++) {
      pts.add(Offset(1000 - (i + .5) * (1000 / 6), ys[i]));
    }
    final path = Path()..moveTo(pts[0].dx, pts[0].dy);
    for (var i = 0; i < 5; i++) {
      final a = pts[i], b = pts[i + 1];
      final mx = (a.dx + b.dx) / 2;
      path.cubicTo(mx, a.dy, mx, b.dy, b.dx, b.dy);
    }
    final bg = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFFC8D6DD);
    for (final m in path.computeMetrics()) {
      double d = 0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, math.min(d + 3, m.length)), bg);
        d += 10;
      }
      canvas.drawPath(
          m.extractPath(0, m.length * frac),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.6
            ..strokeCap = StrokeCap.round
            ..color = const Color(0xFF0C2A43));
    }
    for (var i = 0; i < 6; i++) {
      if (i == active) {
        canvas.drawCircle(pts[i], 16, Paint()..color = const Color(0x4735D1C4));
      }
      canvas.drawCircle(
          pts[i],
          6.5,
          Paint()
            ..color = i <= active ? const Color(0xFF0C2A43) : const Color(0xFFD4E0E6));
    }
  }

  @override
  bool shouldRepaint(covariant RoadPainter old) =>
      old.frac != frac || old.active != active;
}

/// مؤشر المقارنة قبل/بعد: يقص الطبقة العلوية من اليسار
class InsetClipper extends CustomClipper<Rect> {
  final double pos; // 0..1 من اليسار
  InsetClipper(this.pos);
  @override
  Rect getClip(Size size) => Rect.fromLTRB(size.width * pos, 0, size.width, size.height);
  @override
  bool shouldReclip(covariant InsetClipper old) => old.pos != pos;
}

// يحافظ على ظهور SceneView من هذا الملف عند الاستيراد
typedef SceneAlias = SceneView;
