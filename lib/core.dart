import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// ألوان التصميم
class C {
  static const ink = Color(0xFF06202B);
  static const ink2 = Color(0xFF0A2B3A);
  static const ink3 = Color(0xFF0F394B);
  static const paper = Color(0xFFF3F8F8);
  static const line = Color(0xFFD9E5E9);
  static const text = Color(0xFF0A2330);
  static const muted = Color(0xFF5B7482);
  static const accent = Color(0xFF8FB6F2);
  static const cyan = Color(0xFF35D1C4);
  static const btn = Color(0xFF0C2A43);
  static const onInk = Color(0xFFEAF4F7);
  static const onInkMuted = Color(0xFF9BB6C2);
  static const soft = Color(0xFFEEF5F9);
}

/// لو ضفت الخط في pubspec سيُستخدم، وإلا يرجع لخط النظام.
const String kFont = 'IBMPlexSansArabic';

TextStyle ts(double size,
    {FontWeight w = FontWeight.w400, Color c = C.text, double h = 1.7}) {
  return TextStyle(
      fontFamily: kFont, fontSize: size, fontWeight: w, color: c, height: h);
}

/// تبديل اللغة (عربي / EN) لعناصر مختارة
final ValueNotifier<bool> isEn = ValueNotifier<bool>(false);
String tr(String ar, String en) => isEn.value ? en : ar;

bool wideOf(BuildContext c, [double w = 980]) =>
    MediaQuery.of(c).size.width >= w;

Future<void> openUrl(String u) async {
  await launchUrl(Uri.parse(u), webOnlyWindowName: '_blank');
}

/// حاوية بعرض أقصى وهوامش جانبية
class Contain extends StatelessWidget {
  final Widget child;
  final double max;
  const Contain({super.key, required this.child, this.max = 1120});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: max),
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16), child: child),
      ),
    );
  }
}

enum BK { dark, light, ghost, accent }

class Btn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final BK kind;
  final bool small;
  final IconData? icon;
  const Btn(this.label,
      {super.key,
      required this.onTap,
      this.kind = BK.light,
      this.small = false,
      this.icon});

  @override
  Widget build(BuildContext context) {
    Color bg, fg, bd;
    switch (kind) {
      case BK.dark:
        bg = C.btn;
        fg = Colors.white;
        bd = C.btn;
        break;
      case BK.ghost:
        bg = const Color(0x0AFFFFFF);
        fg = C.onInk;
        bd = const Color(0x2EFFFFFF);
        break;
      case BK.accent:
        bg = C.accent;
        fg = const Color(0xFF0A2236);
        bd = C.accent;
        break;
      case BK.light:
        bg = Colors.white;
        fg = C.text;
        bd = C.line;
        break;
    }
    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: bd)),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: small ? 16 : 20, vertical: small ? 8 : 12),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(label,
                style: ts(small ? 12.5 : 13.5, w: FontWeight.w600, c: fg)),
            if (icon != null) ...[
              const SizedBox(width: 8),
              Icon(icon, size: 16, color: fg),
            ],
          ]),
        ),
      ),
    );
  }
}

/// عنوان قسم: eyebrow + عنوان + وصف
class Head extends StatelessWidget {
  final String eyebrow, title;
  final String? lead;
  final bool ink, center;
  final double? size;
  const Head(
      {super.key,
      required this.eyebrow,
      required this.title,
      this.lead,
      this.ink = false,
      this.center = false,
      this.size});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final sz = size ?? (w >= 980 ? 38.0 : (w >= 600 ? 30.0 : 25.0));
    final muted = ink ? C.onInkMuted : C.muted;
    return Column(
      crossAxisAlignment:
          center ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(eyebrow, style: ts(12, w: FontWeight.w500, c: muted)),
        const SizedBox(height: 6),
        Text(title,
            textAlign: center ? TextAlign.center : TextAlign.start,
            style: ts(sz,
                w: FontWeight.w700, c: ink ? Colors.white : C.text, h: 1.3)),
        if (lead != null) ...[
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(lead!,
                textAlign: center ? TextAlign.center : TextAlign.start,
                style: ts(14.5, c: muted)),
          ),
        ],
      ],
    );
  }
}

/// شريط بخلفية "الحبر" (تيل داكن) مع توهج وشبكة خفيفة
class InkBand extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  const InkBand({super.key, required this.child, this.padding = EdgeInsets.zero});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [C.ink2, C.ink]),
      ),
      child: Stack(children: [
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                    center: const Alignment(-0.8, -1.0),
                    radius: 1.0,
                    colors: [
                      C.cyan.withOpacity(0.16),
                      C.cyan.withOpacity(0.0)
                    ]),
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                    center: const Alignment(1.0, 1.0),
                    radius: 1.0,
                    colors: [
                      const Color(0xFF4678C8).withOpacity(0.18),
                      const Color(0xFF4678C8).withOpacity(0.0)
                    ]),
              ),
            ),
          ),
        ),
        Positioned.fill(
            child: IgnorePointer(child: CustomPaint(painter: _GridPainter()))),
        Padding(padding: padding, child: child),
      ]),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0x0AFFFFFF)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 56) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
    }
    for (double y = 0; y < size.height; y += 56) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// أكورديون
class Acc extends StatefulWidget {
  final List<List<String>> items;
  final int first;
  const Acc({super.key, required this.items, this.first = 0});
  @override
  State<Acc> createState() => _AccState();
}

class _AccState extends State<Acc> {
  late int open = widget.first;

  @override
  Widget build(BuildContext context) {
    final n = widget.items.length;
    return Column(children: [
      for (var i = 0; i < n; i++)
        Container(
          decoration: BoxDecoration(
            border: i == n - 1
                ? null
                : const Border(bottom: BorderSide(color: Color(0xFFE8EFF2))),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            InkWell(
              onTap: () => setState(() => open = open == i ? -1 : i),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
                child: Row(children: [
                  Expanded(
                      child: Text(widget.items[i][0],
                          style: ts(14, w: FontWeight.w600))),
                  const SizedBox(width: 14),
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: open == i ? C.soft : Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: C.line),
                    ),
                    child: AnimatedRotation(
                      turns: open == i ? 0.5 : 0,
                      duration: const Duration(milliseconds: 250),
                      child: const Icon(Icons.keyboard_arrow_down,
                          size: 18, color: C.text),
                    ),
                  ),
                ]),
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOut,
              alignment: Alignment.topCenter,
              child: open == i
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(4, 0, 4, 18),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 680),
                        child: Text(widget.items[i][1],
                            style: ts(13, c: C.muted)),
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ]),
        ),
    ]);
  }
}

/// بطاقة بيضاء بإطار
BoxDecoration cardBox({Color color = Colors.white, double r = 18}) =>
    BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(r),
      border: Border.all(color: C.line),
    );

/// خلفية خفيفة للمقاطع الفاتحة
Widget lightBand({required Widget child, EdgeInsets? padding, Color? color}) {
  return Container(
    color: color ?? C.paper,
    padding: padding ?? const EdgeInsets.symmetric(vertical: 80),
    child: child,
  );
}

/// تمويه للهيدر
Widget blurBox({required Widget child}) => ClipRect(
    child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14), child: child));
