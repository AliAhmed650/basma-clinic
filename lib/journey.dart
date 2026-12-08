import 'package:flutter/material.dart';
import 'core.dart';
import 'scene.dart';

const kSteps = [
  'الاستشارة والتصوير المقطعي',
  'التخطيط الرقمي للموقع والعمق',
  'وضع الغرسة التيتانيوم',
  'فترة الالتئام والاندماج العظمي',
  'تركيب الدعامة والتاج المطابق',
  'النتيجة النهائية المتزنة',
];

const _area = {
  'single': 'بين الأسنان المجاورة',
  'bridge': 'في المنطقة الخالية من الأسنان',
  'full': 'على امتداد الفك بالكامل'
};

String stepDesc(String m, int i) {
  final impl = m == 'single' ? 'الغرسة' : 'الغرسات';
  switch (i) {
    case 0:
      return 'نبدأ بفحص اللثة والأنسجة وصور مقطعية دقيقة لتقييم كثافة العظم والمساحة المتوفرة ${_area[m]}.';
    case 1:
      return 'نحدد موضع $impl وعمقها وزاويتها رقمياً على نموذج ثلاثي الأبعاد قبل أي خطوة جراحية، لتكون الخطة واضحة لك ولنا.';
    case 2:
      return 'توضع $impl بهدوء وتدرج في الموضع المخطط له، ثم يُغلق نسيج اللثة بلطف لحماية المنطقة في بداية التعافي.';
    case 3:
      return 'يلتحم العظم حول التيتانيوم تدريجياً خلال أسابيع إلى أشهر، وتختلف المدة من حالة لأخرى حسب استجابة العظم.';
    case 4:
      return 'بعد التأكد من ثبات $impl والتئام اللثة، تُركّب الدعامة والتاج المطابق ليلتقيا بدقة مع الأسنان المجاورة.';
    default:
      return 'استعادة توازن المضغ والمظهر الطبيعي، مع خطة متابعة وعناية تحافظ على استقرار النتيجة.';
  }
}

/// قسم الرحلة: على الشاشات الكبيرة يثبت المشهد ويتغير مع السكرول
class JourneySection extends StatefulWidget {
  final ScrollController controller;
  final double headerH;
  const JourneySection(
      {super.key, required this.controller, required this.headerH});
  @override
  State<JourneySection> createState() => _JourneySectionState();
}

class _JourneySectionState extends State<JourneySection> {
  String mode = 'single';
  int step = 0;
  final GlobalKey _box = GlobalKey();

  bool _pinned(Size s) => s.width >= 860 && s.height >= 640;
  double _stick(Size s) => s.height - widget.headerH;
  double _span(Size s) => _stick(s) * 3.2;

  double _dy() {
    final ro = _box.currentContext?.findRenderObject();
    if (ro is! RenderBox || !ro.attached) return 0;
    return ro.localToGlobal(Offset.zero).dy;
  }

  double _shift(Size s) {
    final v = widget.headerH - _dy();
    final sp = _span(s);
    return v < 0 ? 0 : (v > sp ? sp : v);
  }

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_tick);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_tick);
    super.dispose();
  }

  void _tick() {
    if (!mounted) return;
    final s = MediaQuery.of(context).size;
    if (!_pinned(s)) return;
    final sp = _span(s);
    final p = sp > 0 ? _shift(s) / sp : 0.0;
    var ns = (p * 6).floor();
    if (ns > 5) ns = 5;
    if (ns < 0) ns = 0;
    if (ns != step) setState(() => step = ns);
  }

  void _goStep(int i, Size s) {
    if (_pinned(s)) {
      final top = widget.controller.offset + _dy() - widget.headerH;
      widget.controller.animateTo(top + _span(s) * ((i + .5) / 6),
          duration: const Duration(milliseconds: 700), curve: Curves.easeInOut);
    } else {
      setState(() => step = i);
    }
  }

  Widget _modeSeg() {
    const labels = {
      'single': 'سن واحد',
      'bridge': 'جسر (عدة أسنان)',
      'full': 'دعم الفك الكامل'
    };
    const labelsEn = {
      'single': 'Single tooth',
      'bridge': 'Bridge (several)',
      'full': 'Full arch'
    };
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0x0FFFFFFF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x1AFFFFFF)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        for (final k in ['single', 'bridge', 'full'])
          GestureDetector(
            onTap: () => setState(() => mode = k),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: mode == k ? C.accent : Colors.transparent,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Text(tr(labels[k]!, labelsEn[k]!),
                  style: ts(12,
                      w: mode == k ? FontWeight.w700 : FontWeight.w400,
                      c: mode == k ? const Color(0xFF0A2236) : C.onInkMuted)),
            ),
          ),
      ]),
    );
  }

  Widget _stepBtn(int i, Size s) {
    final on = i == step, done = i < step;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => _goStep(i, s),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 9),
            decoration: BoxDecoration(
              color: on ? const Color(0x1F8FB6F2) : const Color(0x08FFFFFF),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: on ? C.accent : const Color(0x1AFFFFFF)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 2,
                width: on ? 34 : (done ? 26 : 16),
                color: on ? C.accent : (done ? C.cyan : const Color(0x40FFFFFF)),
              ),
              const SizedBox(height: 6),
              Text('0${i + 1}  ${kSteps[i]}',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: ts(11, h: 1.45, c: on ? Colors.white : C.onInkMuted)),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _content(Size s, bool pinned) {
    final wide = s.width >= 860;
    final head = Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.end,
      runSpacing: 14,
      spacing: 16,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Head(
            ink: true,
            size: wide ? 32 : 24,
            eyebrow: tr('التجربة البصرية — رحلة الزراعة', 'Visual experience · the implant journey'),
            title: tr('ما نعطيك وعود، نعطيك خطة واضحة تناسب حالتك',
                "We don't make promises, we give you a clear plan that fits your case"),
          ),
        ),
        _modeSeg(),
      ],
    );
    final stage = Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0x14FFFFFF)),
        boxShadow: const [
          BoxShadow(color: Color(0x99000000), blurRadius: 40, offset: Offset(0, 24), spreadRadius: -24)
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: SizedBox.expand(child: SceneView(mode: mode, stage: step)),
    );
    final info = Container(
      constraints: const BoxConstraints(minHeight: 56),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0x0DFFFFFF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x1AFFFFFF)),
      ),
      child: Flex(
        direction: wide ? Axis.horizontal : Axis.vertical,
        crossAxisAlignment: wide ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Row(mainAxisSize: MainAxisSize.min, children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(color: C.accent, borderRadius: BorderRadius.circular(6)),
              child: Text('0${step + 1}',
                  style: ts(11, w: FontWeight.w700, c: const Color(0xFF0A2236))),
            ),
            const SizedBox(width: 10),
            Text(kSteps[step], style: ts(14, w: FontWeight.w700, c: Colors.white)),
          ]),
          SizedBox(width: wide ? 14 : 0, height: wide ? 0 : 4),
          if (wide)
            Expanded(child: Text(stepDesc(mode, step), style: ts(12.5, c: C.onInkMuted, h: 1.6)))
          else
            Text(stepDesc(mode, step), style: ts(12.5, c: C.onInkMuted, h: 1.6)),
        ],
      ),
    );
    final steps = wide
        ? Row(children: [for (var i = 0; i < 6; i++) _stepBtn(i, s)])
        : Column(children: [
            Row(children: [for (var i = 0; i < 3; i++) _stepBtn(i, s)]),
            const SizedBox(height: 8),
            Row(children: [for (var i = 3; i < 6; i++) _stepBtn(i, s)]),
          ]);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 22),
      child: Column(
        mainAxisSize: pinned ? MainAxisSize.max : MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          head,
          const SizedBox(height: 14),
          if (pinned) Expanded(child: stage) else AspectRatio(aspectRatio: 16 / 9, child: stage),
          const SizedBox(height: 12),
          info,
          const SizedBox(height: 10),
          steps,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size;
    final pinned = _pinned(s);
    if (!pinned) {
      return InkBand(child: Contain(child: _content(s, false)));
    }
    final stick = _stick(s);
    final total = stick + _span(s);
    return InkBand(
      child: SizedBox(
        key: _box,
        height: total,
        child: Stack(children: [
          AnimatedBuilder(
            animation: widget.controller,
            child: SizedBox(height: stick, child: Contain(child: _content(s, true))),
            builder: (c, child) => Transform.translate(
                offset: Offset(0, _shift(s)), child: child),
          ),
        ]),
      ),
    );
  }
}
