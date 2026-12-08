import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

/// مشهد المقطع التشريحي للفك. المراحل 0..5 (و -1 = قبل التعويض بدون عناصر).
class Cfg {
  final List<double> nat, imp, crowns;
  final double cw, ch;
  final bool base;
  const Cfg(this.nat, this.imp, this.crowns, this.cw, this.ch, this.base);
}

const Map<String, Cfg> kCfg = {
  'single': Cfg([270, 530], [400], [400], 108, 112, false),
  'bridge': Cfg([150, 650], [290, 510], [290, 400, 510], 104, 110, false),
  'full': Cfg([], [250, 350, 450, 550], [150, 250, 350, 450, 550, 650], 90, 104, true),
};

class SceneView extends StatefulWidget {
  final String mode;
  final int stage;
  final bool loop;
  const SceneView({super.key, required this.mode, required this.stage, this.loop = true});
  @override
  State<SceneView> createState() => _SceneViewState();
}

class _SceneViewState extends State<SceneView> with TickerProviderStateMixin {
  late final AnimationController _move;
  late final AnimationController _loop;
  double _from = 0, _to = 0;

  double get _cur =>
      _from + (_to - _from) * Curves.easeInOut.transform(_move.value);

  @override
  void initState() {
    super.initState();
    _from = _to = widget.stage.toDouble();
    _move = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));
    _loop = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 3200));
    if (widget.loop) _loop.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(covariant SceneView old) {
    super.didUpdateWidget(old);
    if (old.stage != widget.stage) {
      _from = _cur;
      _to = widget.stage.toDouble();
      _move.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _move.dispose();
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        size: Size.infinite,
        painter: ScenePainter(
          mode: widget.mode,
          stage: () => _cur,
          loop: _loop,
          repaint: Listenable.merge([_move, _loop]),
        ),
      ),
    );
  }
}

double _c(double v) => v < 0 ? 0 : (v > 1 ? 1 : v);
double _r(double s, int a, int b) => _c(s - (a - 1)) * _c((b + 1) - s);

void _grp(Canvas c, double a, VoidCallback f) {
  if (a <= 0.01) return;
  if (a >= 0.99) {
    f();
    return;
  }
  c.saveLayer(null, Paint()..color = Color.fromRGBO(0, 0, 0, a));
  f();
  c.restore();
}

Paint _lin(Rect r, List<Color> cols,
    {List<double>? stops, bool horiz = false}) {
  return Paint()
    ..shader = LinearGradient(
      begin: horiz ? Alignment.centerLeft : Alignment.topCenter,
      end: horiz ? Alignment.centerRight : Alignment.bottomCenter,
      colors: cols,
      stops: stops,
    ).createShader(r);
}

void _dash(Canvas c, Path p, Paint paint, double on, double off) {
  for (final m in p.computeMetrics()) {
    double d = 0;
    while (d < m.length) {
      c.drawPath(m.extractPath(d, math.min(d + on, m.length)), paint);
      d += on + off;
    }
  }
}

void _text(Canvas c, String s, Offset o, double size, Color col,
    {bool right = false, FontWeight w = FontWeight.w600}) {
  final tp = TextPainter(
    text: TextSpan(
        text: s, style: TextStyle(fontSize: size, color: col, fontWeight: w)),
    textDirection: TextDirection.ltr,
  )..layout();
  c.drawText(tp, right ? Offset(o.dx - tp.width, o.dy) : o);
}

extension _Dt on Canvas {
  void drawText(TextPainter tp, Offset o) => tp.paint(this, o);
}

Path crownPath(double w, double h) {
  final a = w / 2;
  return Path()
    ..moveTo(-a, 0)
    ..cubicTo(-a - 4, -h * .35, -a - 6, -h * .7, -a * .78, -h * .88)
    ..cubicTo(-a * .62, -h * .99, -a * .4, -h, -a * .26, -h * .9)
    ..cubicTo(-a * .14, -h * .82, a * .14, -h * .82, a * .26, -h * .9)
    ..cubicTo(a * .4, -h, a * .62, -h * .99, a * .78, -h * .88)
    ..cubicTo(a + 6, -h * .7, a + 4, -h * .35, a, 0)
    ..quadraticBezierTo(0, h * .1, -a, 0)
    ..close();
}

Path rootPath(double w) {
  return Path()
    ..moveTo(-w * .42, 0)
    ..cubicTo(-w * .46, 40, -w * .38, 86, -w * .3, 118)
    ..cubicTo(-w * .26, 134, -w * .12, 132, -w * .1, 116)
    ..cubicTo(-w * .06, 80, -w * .02, 40, 0, 6)
    ..close()
    ..moveTo(w * .42, 0)
    ..cubicTo(w * .46, 40, w * .38, 86, w * .3, 118)
    ..cubicTo(w * .26, 134, w * .12, 132, w * .1, 116)
    ..cubicTo(w * .06, 80, w * .02, 40, 0, 6)
    ..close();
}

Path fixturePath() {
  return Path()
    ..moveTo(-20, 0)
    ..lineTo(20, 0)
    ..lineTo(19, 86)
    ..quadraticBezierTo(18, 104, 0, 112)
    ..quadraticBezierTo(-18, 104, -19, 86)
    ..close();
}

Path _fixtureClip() {
  return Path()
    ..moveTo(-24, 0)
    ..lineTo(24, 0)
    ..lineTo(22, 90)
    ..quadraticBezierTo(20, 108, 0, 114)
    ..quadraticBezierTo(-20, 108, -22, 90)
    ..close();
}

Paint _metal(Rect r) => _lin(
    r,
    const [
      Color(0xFF6F7C86),
      Color(0xFFF4F7F9),
      Color(0xFFA9B4BC),
      Color(0xFF66737D)
    ],
    stops: const [0, .35, .65, 1],
    horiz: true);

List<ui.Offset>? _p1, _p2, _p3, _p4;
void _boneDots() {
  if (_p1 != null) return;
  _p1 = [];
  _p2 = [];
  _p3 = [];
  _p4 = [];
  for (double x = 96; x < 704; x += 26) {
    for (double y = 232; y < 420; y += 24) {
      _p1!.add(Offset(x + 6, y + 6));
      _p2!.add(Offset(x + 18, y + 9));
      _p3!.add(Offset(x + 11, y + 18));
      _p4!.add(Offset(x + 23, y + 20));
    }
  }
}

class ScenePainter extends CustomPainter {
  final String mode;
  final double Function() stage;
  final Animation<double> loop;
  ScenePainter(
      {required this.mode,
      required this.stage,
      required this.loop,
      Listenable? repaint})
      : super(repaint: repaint);

  @override
  void paint(Canvas canvas, Size size) {
    final sf = stage();
    final lp = Curves.easeInOut.transform(loop.value);
    final full = Offset.zero & size;
    canvas.drawRect(
        full,
        Paint()
          ..shader = const RadialGradient(
            center: Alignment(0, -.16),
            radius: .9,
            colors: [Color(0xFF123E55), Color(0xFF0A2536), Color(0xFF051520)],
            stops: [0, .6, 1],
          ).createShader(full));
    final s = math.min(size.width / 800, size.height / 460);
    canvas.save();
    canvas.translate((size.width - 800 * s) / 2, (size.height - 460 * s) / 2);
    canvas.scale(s);
    canvas.clipRect(const Rect.fromLTWH(0, 0, 800, 460));
    _scene(canvas, sf, lp);
    canvas.restore();
  }

  void _scene(Canvas canvas, double sf, double lp) {
    final c = kCfg[mode]!;
    final glass = Path()
      ..moveTo(88, 186)
      ..lineTo(712, 186)
      ..lineTo(712, 392)
      ..quadraticBezierTo(712, 428, 676, 428)
      ..lineTo(124, 428)
      ..quadraticBezierTo(88, 428, 88, 392)
      ..close();

    // ---- العظم ----
    final bone = Path()
      ..moveTo(96, 232)
      ..lineTo(704, 232)
      ..lineTo(704, 388)
      ..quadraticBezierTo(704, 420, 672, 420)
      ..lineTo(128, 420)
      ..quadraticBezierTo(96, 420, 96, 388)
      ..close();
    canvas.drawPath(bone, Paint()..color = const Color(0xFFE8D5AE));
    _boneDots();
    canvas.save();
    canvas.clipPath(bone);
    Paint dots(double w, int a) => Paint()
      ..color = Color.fromARGB(a, 0x9A, 0x7A, 0x50)
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round;
    canvas.drawPoints(ui.PointMode.points, _p1!, dots(7, 140));
    canvas.drawPoints(ui.PointMode.points, _p2!, dots(6, 125));
    canvas.drawPoints(ui.PointMode.points, _p3!, dots(7, 125));
    canvas.drawPoints(ui.PointMode.points, _p4!, dots(4, 110));
    canvas.drawRect(
        const Rect.fromLTWH(96, 232, 608, 188),
        _lin(const Rect.fromLTWH(96, 232, 608, 188), const [
          Color(0x47FFFFFF),
          Color(0x00FFFFFF),
          Color(0x524B2F12)
        ], stops: const [0, .6, 1]));
    canvas.restore();
    canvas.drawPath(
        Path()
          ..moveTo(96, 236)
          ..lineTo(96, 388)
          ..quadraticBezierTo(96, 420, 128, 420)
          ..lineTo(672, 420)
          ..quadraticBezierTo(704, 420, 704, 388)
          ..lineTo(704, 236),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6
          ..color = const Color(0xB3F6EAD0));

    // ---- جذور الأسنان الطبيعية ----
    for (final x in c.nat) {
      canvas.save();
      canvas.translate(x, 200);
      final r = Rect.fromLTWH(-c.cw / 2, 0, c.cw, 134);
      canvas.drawPath(rootPath(c.cw),
          _lin(r, const [Color(0xFFEFE0C2), Color(0xFFCDB68C)]));
      canvas.drawPath(
          rootPath(c.cw),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2
            ..color = const Color(0xFFB9A173));
      final cp = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..color = const Color(0xB3BDA57A);
      canvas.drawLine(Offset(-c.cw * .28, 24), Offset(-c.cw * .2, 106), cp);
      canvas.drawLine(Offset(c.cw * .28, 24), Offset(c.cw * .2, 106), cp);
      canvas.restore();
    }

    // ---- اللثة ----
    const gumRect = Rect.fromLTWH(96, 192, 608, 48);
    final gumPaint = _lin(gumRect, const [Color(0xFFF4AAB2), Color(0xFFD97882)]);
    canvas.drawPath(
        Path()
          ..moveTo(96, 240)
          ..lineTo(96, 206)
          ..quadraticBezierTo(96, 192, 118, 192)
          ..lineTo(682, 192)
          ..quadraticBezierTo(704, 192, 704, 206)
          ..lineTo(704, 240)
          ..close(),
        gumPaint);
    canvas.drawLine(
        const Offset(110, 200),
        const Offset(690, 200),
        Paint()
          ..color = const Color(0x59FFFFFF)
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round);
    for (final x in c.nat) {
      for (final sgn in [-1.0, 1.0]) {
        canvas.drawOval(
            Rect.fromCenter(
                center: Offset(x + sgn * (c.cw / 2 + 4), 198),
                width: 26,
                height: 26),
            gumPaint);
      }
    }

    // ---- فتحة اللثة (مرحلة 2) ----
    _grp(canvas, _r(sf, 2, 2), () {
      for (final x in c.imp) {
        canvas.drawRRect(
            RRect.fromRectAndRadius(
                Rect.fromLTWH(x - 19, 192, 38, 42), const Radius.circular(4)),
            Paint()..color = const Color(0xFF0A2230));
      }
    });

    // ---- التخطيط (مرحلة 1) ----
    _grp(canvas, _r(sf, 1, 1), () {
      for (var k = 0; k < c.imp.length; k++) {
        final x = c.imp[k];
        canvas.save();
        canvas.translate(x, 232);
        canvas.drawPath(
            fixturePath(), Paint()..color = const Color(0x2935D1C4));
        _dash(
            canvas,
            fixturePath(),
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.6
              ..color = const Color(0xFF35D1C4),
            5,
            4);
        _dash(
            canvas,
            Path()
              ..moveTo(0, -150)
              ..lineTo(0, 130),
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1
              ..color = const Color(0xB335D1C4),
            2,
            5);
        if (k == 0) {
          final bp = Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.3
            ..color = const Color(0xFF9FE8E0);
          canvas.drawLine(const Offset(38, 0), const Offset(48, 0), bp);
          canvas.drawLine(const Offset(38, 112), const Offset(48, 112), bp);
          canvas.drawLine(const Offset(43, 0), const Offset(43, 112), bp);
          _text(canvas, '10 mm', const Offset(54, 50), 12, const Color(0xFF9FE8E0));
          _text(canvas, 'Ø 4.1', const Offset(-48, -30), 11, const Color(0xFF9FE8E0),
              right: true);
        }
        canvas.drawCircle(Offset.zero, 4, Paint()..color = const Color(0xFF35D1C4));
        canvas.restore();
      }
    });

    // ---- الغرسة ----
    final slide = -70 * (1 - _c(sf - 1));
    _grp(canvas, _r(sf, 2, 5), () {
      for (final x in c.imp) {
        canvas.save();
        canvas.translate(x, 232 + slide);
        canvas.drawPath(
            fixturePath(), _metal(const Rect.fromLTWH(-20, 0, 40, 112)));
        canvas.save();
        canvas.clipPath(_fixtureClip());
        final th = Paint()..color = const Color(0x8CFFFFFF);
        for (double y = 10; y <= 96; y += 9) {
          final hw = 23 - math.max(0, y - 66) * .24;
          canvas.drawRRect(
              RRect.fromRectAndRadius(
                  Rect.fromLTWH(-hw, y, hw * 2, 5), const Radius.circular(2.5)),
              th);
        }
        canvas.restore();
        canvas.drawPath(
            fixturePath(),
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1
              ..color = const Color(0xFF56626B));
        canvas.restore();
      }
    });

    // ---- غطاء الغرسة (مرحلة 2) ----
    _grp(canvas, _r(sf, 2, 2), () {
      for (final x in c.imp) {
        final rr = RRect.fromRectAndRadius(
            Rect.fromLTWH(x - 17, 223, 34, 9), const Radius.circular(3));
        canvas.drawRRect(rr, Paint()..color = const Color(0xFFAAB5BD));
        canvas.drawRRect(
            rr,
            Paint()
              ..style = PaintingStyle.stroke
              ..color = const Color(0xFF6B7780));
        canvas.drawLine(
            Offset(x - 7, 227.5),
            Offset(x + 7, 227.5),
            Paint()
              ..strokeWidth = 2
              ..strokeCap = StrokeCap.round
              ..color = const Color(0xFF6B7780));
      }
    });

    // ---- اللثة تغطي + هالة الالتحام (مرحلة 3) ----
    _grp(canvas, _r(sf, 3, 3), () {
      for (final x in c.imp) {
        canvas.drawPath(
            Path()
              ..moveTo(x - 26, 240)
              ..quadraticBezierTo(x - 22, 190, x, 188)
              ..quadraticBezierTo(x + 22, 190, x + 26, 240)
              ..close(),
            gumPaint);
        final k = 1 + .08 * lp;
        final rect = Rect.fromCenter(
            center: Offset(x, 292), width: 72 * k, height: 144 * k);
        canvas.drawOval(rect, Paint()..color = const Color(0x2935D1C4));
        canvas.drawOval(
            rect,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.4
              ..color = Color.fromRGBO(53, 209, 196, .7 - .25 * lp));
      }
    });

    // ---- الدعامة (4,5) ----
    _grp(canvas, _r(sf, 4, 5), () {
      for (final x in c.imp) {
        canvas.save();
        canvas.translate(x, 232);
        final ab = Path()
          ..moveTo(-17, 2)
          ..lineTo(-12, -58)
          ..quadraticBezierTo(0, -64, 12, -58)
          ..lineTo(17, 2)
          ..close();
        canvas.drawPath(ab, _metal(const Rect.fromLTWH(-17, -64, 34, 66)));
        canvas.drawPath(
            ab,
            Paint()
              ..style = PaintingStyle.stroke
              ..color = const Color(0xFF56626B));
        final col = RRect.fromRectAndRadius(
            const Rect.fromLTWH(-20, -8, 40, 9), const Radius.circular(3));
        canvas.drawRRect(col, _metal(const Rect.fromLTWH(-20, -8, 40, 9)));
        canvas.drawRRect(
            col,
            Paint()
              ..style = PaintingStyle.stroke
              ..color = const Color(0xFF56626B));
        canvas.restore();
      }
    });

    // ---- مسح CBCT (مرحلة 0) ----
    _grp(canvas, _r(sf, 0, 0), () {
      canvas.save();
      canvas.clipPath(glass);
      canvas.save();
      canvas.translate(0, 230 * lp);
      canvas.drawRect(
          const Rect.fromLTWH(88, 150, 624, 46),
          _lin(const Rect.fromLTWH(88, 150, 624, 46),
              const [Color(0x0035D1C4), Color(0x7335D1C4)]));
      canvas.drawRect(const Rect.fromLTWH(88, 195, 624, 2.4),
          Paint()..color = const Color(0xFF7FF3E8));
      canvas.restore();
      final gp = Paint()
        ..color = const Color(0x1F7FF3E8)
        ..strokeWidth = 1;
      for (double k = 100; k < 710; k += 40) {
        canvas.drawLine(Offset(k, 186), Offset(k, 428), gp);
      }
      for (double j = 200; j < 430; j += 40) {
        canvas.drawLine(Offset(88, j), Offset(712, j), gp);
      }
      canvas.restore();
      _text(canvas, 'CBCT', const Offset(106, 200), 12, const Color(0xFF9FE8E0));
    });

    // ---- التيجان ----
    void drawCrown(Rect gr) {
      final p = crownPath(c.cw, c.ch);
      canvas.drawPath(
          p,
          _lin(gr, const [
            Color(0xFFFFFEFB),
            Color(0xFFF0E9DC),
            Color(0xFFD8CCB6)
          ], stops: const [0, .7, 1]));
      canvas.drawPath(
          p,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2
            ..color = const Color(0xFFC9BDA6));
      canvas.drawPath(
          Path()
            ..moveTo(-c.cw * .3, -c.ch * .75)
            ..quadraticBezierTo(-c.cw * .18, -c.ch * .92, -c.cw * .06, -c.ch * .82),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5
            ..strokeCap = StrokeCap.round
            ..color = const Color(0xCCFFFFFF));
    }

    final cr = Rect.fromLTWH(-c.cw / 2, -c.ch, c.cw, c.ch);
    for (final x in c.nat) {
      canvas.save();
      canvas.translate(x, 204);
      drawCrown(cr);
      canvas.restore();
    }
    if (c.base) {
      _grp(canvas, _r(sf, 5, 5), () {
        canvas.drawRRect(
            RRect.fromRectAndRadius(
                const Rect.fromLTWH(96, 190, 608, 22), const Radius.circular(11)),
            gumPaint);
      });
    }
    final hov = -84 * (1 - _c(sf - 4));
    _grp(canvas, _r(sf, 4, 5), () {
      for (final x in c.crowns) {
        canvas.save();
        canvas.translate(x, 204 + hov);
        drawCrown(cr);
        canvas.restore();
      }
    });

    // ---- الزجاج ----
    canvas.drawPath(glass, Paint()..color = const Color(0x0F82C8FF));
    canvas.drawPath(
        glass,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..shader = const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xCC9FD6FF), Color(0x405AA3E8)],
          ).createShader(const Rect.fromLTWH(88, 186, 624, 242)));

    // ---- لمعة النتيجة (5) ----
    _grp(canvas, _r(sf, 5, 5), () {
      final first = c.crowns.first, last = c.crowns.last;
      final sp = [
        [first - 40, 80.0, 1.0],
        [last + 46, 96.0, 1.3],
        [(first + last) / 2, 62.0, 0.9],
      ];
      for (var k = 0; k < sp.length; k++) {
        final sc = sp[k][2] * (0.7 + 0.3 * math.cos(2 * math.pi * (lp + k * .25)));
        canvas.save();
        canvas.translate(sp[k][0], sp[k][1]);
        canvas.scale(sc);
        canvas.drawPath(
            Path()
              ..moveTo(0, -9)
              ..lineTo(2.4, -2.4)
              ..lineTo(9, 0)
              ..lineTo(2.4, 2.4)
              ..lineTo(0, 9)
              ..lineTo(-2.4, 2.4)
              ..lineTo(-9, 0)
              ..lineTo(-2.4, -2.4)
              ..close(),
            Paint()..color = const Color(0xE6FFFFFF));
        canvas.restore();
      }
    });
  }

  @override
  bool shouldRepaint(covariant ScenePainter old) => old.mode != mode;
}
