import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'core.dart';
import 'scene.dart';
import 'painters.dart';

const kWa = 'https://wa.me/201000000000';

// ===================================================================
// HERO
// ===================================================================
class HeroSection extends StatelessWidget {
  final VoidCallback onBook;
  const HeroSection({super.key, required this.onBook});

  @override
  Widget build(BuildContext context) {
    final wide = wideOf(context);
    final text = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(tr('زراعة الأسنان بخطوات واضحة', 'Dental implants, step by step'),
          style: ts(12, w: FontWeight.w500, c: C.muted)),
      const SizedBox(height: 10),
      Text(
          tr('ابتسامتك تبدأ بخطة واضحة، نشوف لك الحل اللي يناسبك',
              'A clear plan for your smile. We find the solution that fits you.'),
          style: ts(wide ? 54 : 33, w: FontWeight.w700, h: 1.22)),
      const SizedBox(height: 20),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 540),
        child: Text(
            tr('ابتسامة كاملة، وراحة تبان في أكلتك وضحكتك. من أول فحص لحد التاج النهائي، نمشي معاك خطوة بخطوة بخطة تناسب حالتك من غير مبالغة.',
                'A full smile and comfort you notice when you eat and laugh. From the first exam to the final crown, we walk with you step by step, with a plan that fits your case and nothing extra.'),
            style: ts(16, c: C.muted)),
      ),
      const SizedBox(height: 28),
      Wrap(spacing: 12, runSpacing: 12, children: [
        Btn(tr('احجز استشارة زراعة', 'Book an implant consultation'),
            kind: BK.dark, icon: Icons.arrow_back, onTap: onBook),
        Btn(tr('واتساب', 'WhatsApp'),
            icon: Icons.chat_bubble_outline, onTap: () => openUrl(kWa)),
      ]),
      const SizedBox(height: 26),
      Wrap(spacing: 22, runSpacing: 10, children: [
        for (final t in [
          tr('تخطيط ثلاثي الأبعاد CBCT', '3D CBCT scan planning'),
          tr('تعويض فردي · جسر · فك كامل', 'Single · bridge · full arch'),
          tr('خطة مبنية على الفحص والأشعة', 'A plan built on exam and X-rays'),
        ])
          Row(mainAxisSize: MainAxisSize.min, children: [
            Container(
                width: 5,
                height: 5,
                decoration: const BoxDecoration(color: C.cyan, shape: BoxShape.circle)),
            const SizedBox(width: 7),
            Text(t, style: ts(12, c: C.muted)),
          ]),
      ]),
    ]);

    final card = AspectRatio(
      aspectRatio: 1 / .92,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          gradient: const RadialGradient(
              center: Alignment(0, -.25),
              radius: 1.0,
              colors: [Colors.white, Color(0xFFE9F2F6), Color(0xFFDDE9F0)],
              stops: [0, .55, 1]),
          boxShadow: const [
            BoxShadow(
                color: Color(0x590A2B44),
                blurRadius: 80,
                offset: Offset(0, 40),
                spreadRadius: -40)
          ],
        ),
        child: Center(
            child: FractionallySizedBox(widthFactor: .62, child: const ScrewView())),
      ),
    );

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFFE6F5F4), C.paper, Color(0xFFE9F0FA)]),
      ),
      child: Column(children: [
        Contain(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 56, 0, 40),
            child: wide
                ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                    Expanded(flex: 11, child: text),
                    const SizedBox(width: 48),
                    Expanded(flex: 9, child: card),
                  ])
                : Column(children: [
                    text,
                    const SizedBox(height: 28),
                    ConstrainedBox(constraints: const BoxConstraints(maxWidth: 460), child: card),
                  ]),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 36),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
            decoration: BoxDecoration(
              color: const Color(0xB3FFFFFF),
              borderRadius: BorderRadius.circular(99),
              border: Border.all(color: C.line),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.arrow_downward, size: 13, color: C.muted),
              const SizedBox(width: 10),
              Text(tr('اسحب للأسفل لمشاهدة رحلة الزراعة', 'Scroll to watch the implant journey'),
                  style: ts(11.5, c: C.muted)),
            ]),
          ),
        ),
      ]),
    );
  }
}

// ===================================================================
// QUIZ
// ===================================================================
const _qz = [
  ['كم عدد الأسنان المفقودة لديك؟', 'سن واحد', 'عدة أسنان متجاورة', 'معظم الأسنان أو كلها', 'غير متأكد'],
  ['ما أهم ما يشغلك في العلاج؟', 'ثبات يشبه السن الطبيعي', 'سرعة الوصول للنتيجة', 'الحفاظ على الأسنان المجاورة', 'ميزانية مرنة على مراحل'],
  ['كيف تصف حالة اللثة والعظم لديك؟', 'لا أعاني مشاكل معروفة', 'لثة تنزف أو تتراجع أحياناً', 'قيل لي إن العظم قليل', 'لا أعلم'],
];
const _qres = [
  ['غرسة مفردة', 'تعوّض سناً واحداً دون المساس بالأسنان المجاورة، وهي من أكثر الخيارات التي تُناقش في هذه الحالة.'],
  ['جسر مدعوم بالزراعة', 'يعوّض عدة أسنان متجاورة بغرستين أو أكثر دون الاعتماد على الأسنان السليمة.'],
  ['دعم الفك الكامل أو طقم مثبّت بالغرسات', 'يُناقش عند فقد معظم الأسنان، بعدد غرسات موزعة تحمل تركيبة ثابتة أو طقماً مثبتاً.'],
  ['تقييم أولي قبل اختيار الخيار', 'الفحص والتصوير المقطعي هما ما يحدد الخيار الأنسب، ويمكن أن نبدأ بهما بلا التزام بقرار.'],
];
const _qpri = ['ثباتاً يشبه السن الطبيعي', 'سرعة أكبر في المراحل', 'حماية الأسنان المجاورة', 'مرونة في توزيع التكلفة على مراحل'];
const _qbone = ['', 'قد يوصي الطبيب بعلاج اللثة أولاً لضمان أفضل التئام.', 'قد يحتاج الأمر لتقييم العظم وربما تطعيمه قبل الزراعة.', 'سنقيّم اللثة والعظم أولاً بالتصوير المقطعي.'];

class QuizSection extends StatefulWidget {
  final VoidCallback onBook;
  const QuizSection({super.key, required this.onBook});
  @override
  State<QuizSection> createState() => _QuizState();
}

class _QuizState extends State<QuizSection> {
  int step = 0;
  final List<int> ans = [0, 0, 0];

  Widget _dots(int cur) => Row(mainAxisSize: MainAxisSize.min, children: [
        for (var i = 0; i < 3; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsetsDirectional.only(end: 6),
            width: i == cur ? 28 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == cur ? C.btn : (i < cur ? C.cyan : C.line),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
      ]);

  Widget _option(String t, bool sel, VoidCallback tap) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: tap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: sel ? const Color(0xFFEEF5FB) : const Color(0xFFFBFDFD),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: sel ? C.btn : C.line, width: sel ? 1.6 : 1),
        ),
        child: Row(children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: sel ? C.btn : const Color(0xFFB4C5CD), width: sel ? 5 : 1.5),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(t, style: ts(13.5, w: FontWeight.w500))),
        ]),
      ),
    );
  }

  Widget _body() {
    if (step > 2) {
      final r = _qres[ans[0]];
      final bone = _qbone[ans[2]];
      final li = <String>['أولويتك: ${_qpri[ans[1]]}.'];
      if (bone.isNotEmpty) li.add(bone);
      li.add('هذه لمحة عامة فقط، والقرار النهائي يعتمد على فحص الطبيب.');
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('اكتملت الخطوات', style: ts(12, c: C.muted)),
          _dots(3),
        ]),
        const SizedBox(height: 18),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: C.btn, borderRadius: BorderRadius.circular(14)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('الخيار الذي يُناقش غالباً في حالتك', style: ts(11.5, c: C.onInkMuted)),
            const SizedBox(height: 2),
            Text(r[0], style: ts(20, w: FontWeight.w700, c: Colors.white)),
            const SizedBox(height: 6),
            Text(r[1], style: ts(13, c: const Color(0xFFD3E4EC))),
          ]),
        ),
        const SizedBox(height: 14),
        for (final t in li)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                  margin: const EdgeInsets.only(top: 9),
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(color: C.cyan, shape: BoxShape.circle)),
              const SizedBox(width: 10),
              Expanded(child: Text(t, style: ts(13, c: C.muted))),
            ]),
          ),
        const SizedBox(height: 14),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Btn('ابدأ من جديد', onTap: () => setState(() {
                step = 0;
                ans.setAll(0, [0, 0, 0]);
              })),
          Btn('احجز فحصاً وتصويراً', kind: BK.dark, onTap: widget.onBook),
        ]),
      ]);
    }
    final d = _qz[step];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        _dots(step),
        Text('الخطوة ${step + 1} من 3', style: ts(12, c: C.muted)),
      ]),
      const SizedBox(height: 22),
      Text(d[0], style: ts(19, w: FontWeight.w700)),
      const SizedBox(height: 16),
      LayoutBuilder(builder: (c, bc) {
        final two = bc.maxWidth > 520;
        final w = two ? (bc.maxWidth - 10) / 2 : bc.maxWidth;
        return Wrap(spacing: 10, runSpacing: 10, children: [
          for (var i = 0; i < 4; i++)
            SizedBox(
              width: w,
              child: _option(d[i + 1], ans[step] == i, () => setState(() => ans[step] = i)),
            ),
        ]);
      }),
      const SizedBox(height: 22),
      Container(
        padding: const EdgeInsets.only(top: 18),
        decoration: const BoxDecoration(border: Border(top: BorderSide(color: Color(0xFFEDF3F5)))),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Btn(step == 2 ? 'عرض النتيجة' : 'التالي',
              kind: BK.dark, icon: Icons.arrow_back, onTap: () => setState(() => step++)),
          step > 0
              ? TextButton(
                  onPressed: () => setState(() => step--),
                  child: Text('السابق', style: ts(12, c: C.muted)))
              : Text('لا تُحفظ إجاباتك', style: ts(11.5, c: C.muted)),
        ]),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [C.paper, Color(0xFFE9F1F3)]),
      ),
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Contain(
        child: Column(children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Head(
                eyebrow: tr('دليل تفاعلي سريع', 'Quick interactive guide'),
                title: tr('ما الخيارات التي قد تناسب وضعك؟', 'Which options might suit your situation?'),
                lead: 'أجب عن ثلاث خطوات سريعة لتحصل على لمحة توضيحية عن الخيارات التي تناقش عادة في العيادة.',
              ),
            ),
          ),
          const SizedBox(height: 36),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(28, 26, 28, 28),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: C.line),
                boxShadow: const [
                  BoxShadow(color: Color(0x4D0A2B44), blurRadius: 60, offset: Offset(0, 30), spreadRadius: -36)
                ],
              ),
              child: AnimatedSize(
                  duration: const Duration(milliseconds: 250), alignment: Alignment.topCenter, child: _body()),
            ),
          ),
        ]),
      ),
    );
  }
}

// ===================================================================
// ANATOMY + COMPARE
// ===================================================================
class InstallSection extends StatefulWidget {
  const InstallSection({super.key});
  @override
  State<InstallSection> createState() => _InstallState();
}

class _InstallState extends State<InstallSection> {
  int hl = 0;

  Widget _card(int p, String title, String body) {
    final on = hl == p;
    return MouseRegion(
      onEnter: (_) => setState(() => hl = p),
      onExit: (_) => setState(() => hl = 0),
      child: GestureDetector(
        onTap: () => setState(() => hl = p),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          transform: Matrix4.translationValues(0, on ? -2 : 0, 0),
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
          decoration: BoxDecoration(
            color: on ? Colors.white : const Color(0xFFF2F7F9),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: on ? C.cyan : C.line),
            boxShadow: on
                ? const [BoxShadow(color: Color(0x660A2B44), blurRadius: 30, offset: Offset(0, 14), spreadRadius: -18)]
                : null,
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: ts(12, w: FontWeight.w700, c: C.btn)),
            const SizedBox(height: 4),
            Text(body, style: ts(12.5, c: C.muted, h: 1.75)),
          ]),
        ),
      ),
    );
  }

  Widget _img() {
    return MouseRegion(
      onHover: (e) {
        final y = e.localPosition.dy / 322;
        final n = y < .38 ? 1 : (y < .5 ? 2 : 3);
        if (n != hl) setState(() => hl = n);
      },
      onExit: (_) => setState(() => hl = 0),
      child: Container(
        width: 280,
        height: 322,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: C.line),
          gradient: const LinearGradient(
              begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFF6FAFB), Color(0xFFE8F0F4)]),
        ),
        child: CustomPaint(painter: AnatomyPainter(hl)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wide = wideOf(context);
    final c1 = _card(1, '01 · التاج النهائي (Crown)',
        'الجزء الظاهر فوق اللثة، يُصمم بشفافية وشكل ولون ينسجم مع أسنانك الطبيعية في المظهر والمضغ.');
    final c2 = _card(2, '02 · الدعامة (Abutment)',
        'وصلة دقيقة تربط بين الغرسة داخل العظم والتاج الظاهر، وتوجّه انسيابية التاج مع خط اللثة.');
    final c3 = _card(3, '03 · الغرسة (Implant Post)',
        'جسم معدني متوافق حيوياً يوضع داخل العظم ليؤدي دور جذر داعم للتعويض.');

    return Container(
      color: C.paper,
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Contain(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Head(
            eyebrow: tr('هندسة دقيقة', 'Precise engineering'),
            title: tr('تعرّف على أجزاء الزراعة الثلاثة', 'Meet the three parts of an implant'),
            lead: 'مرر على البطاقات أو على الرسم لتتعرف كيف يعمل كل جزء بتناغم مع الآخر، مع تنوع الخامات والتصاميم التي يختارها الطبيب حسب كل حالة.',
          ),
          const SizedBox(height: 44),
          wide
              ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                  Expanded(child: Column(children: [c1, const SizedBox(height: 60), c3])),
                  const SizedBox(width: 28),
                  _img(),
                  const SizedBox(width: 28),
                  Expanded(child: c2),
                ])
              : Column(children: [_img(), const SizedBox(height: 16), c1, const SizedBox(height: 12), c2, const SizedBox(height: 12), c3]),
          const SizedBox(height: 24),
          Text('تختلف تصاميم وخامات الغرسات والدعامات والتيجان من حالة لأخرى، ويحدد الأنسب داخل العيادة بعد التقييم.',
              style: ts(11.5, c: C.muted)),
          const SizedBox(height: 80),
          Head(
            eyebrow: tr('مقارنة هادئة وواضحة', 'A calm, clear comparison'),
            title: tr('مقارنة خيارات التعويض المتاحة', 'Compare the replacement options available'),
            lead: 'نستعرض الفروقات العملية بين الخيارات الأربعة لمساعدتك على تكوين أسئلة واضحة في استشارتك.',
          ),
          const SizedBox(height: 34),
          const _CompareTable(),
        ]),
      ),
    );
  }
}

class _CompareTable extends StatelessWidget {
  const _CompareTable();
  static const cols = ['غرسة مفردة', 'جسر مدعوم بالزراعة', 'دعم الفك الكامل', 'طقم مثبّت بالغرسات'];
  static const rows = [
    ['ماذا يعوّض؟', 'سناً واحداً مفقوداً دون المساس بالأسنان المجاورة السليمة.', 'عدة أسنان مفقودة متجاورة باستخدام غرستين أو أكثر.', 'قوس أسنان كاملاً عبر تركيبة ثابتة محمولة على غرسات موزعة.', 'فكاً كاملاً عبر طقم قابل للإزالة لكنه يثبت على غرسات.'],
    ['لمن قد يناسب؟', 'من فقد سناً واحداً ولديه لثة مستقرة وعظم كافٍ في الموضع.', 'من فقد عدداً من الأسنان ويرغب في بديل ثابت بدل الجسر التقليدي.', 'من فقد معظم الأسنان أو كلها ويبحث عن ثبات يعيد سهولة المضغ.', 'من يعاني من حركة الطقم التقليدي ويفضّل ثباتاً أفضل مع سهولة التنظيف.'],
    ['نقاط تُراعى', 'تتطلب مساحة كافية بين الجذور المجاورة ولثة سليمة.', 'تحتاج التزاماً بالعناية تحت الجسر بأدوات تنظيف مخصصة.', 'يستدعي تخطيطاً متقدماً وفحوصات إطباق دقيقة قبل الاعتماد.', 'يُنزع يومياً للتنظيف ويحتاج صيانة وتبديل دوري حسب الاستهلاك.'],
    ['اعتبارات التعافي', 'متابعة التئام اللثة والاندماج العظمي قبل التاج النهائي؛ المدة تعتمد على كل حالة.', 'التدرج في التعافي عبر عدة نقاط ارتكاز؛ المدة تعتمد على كل حالة.', 'مراحل منتظمة لدمج الغرسات وتعديل دقيق للإطباق؛ المدة تعتمد على كل حالة.', 'فترة استقرار للغرسات قبل تثبيت الطقم؛ تعتمد على كل حالة.'],
  ];

  Widget _cell(String t, TextStyle s) =>
      Padding(padding: const EdgeInsets.all(16), child: Text(t, style: s));

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: cardBox(r: 16),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(builder: (c, bc) {
        final w = math.max(860.0, bc.maxWidth);
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: w,
            child: Table(
              columnWidths: const {
                0: FlexColumnWidth(.7),
                1: FlexColumnWidth(1),
                2: FlexColumnWidth(1),
                3: FlexColumnWidth(1),
                4: FlexColumnWidth(1),
              },
              border: const TableBorder(horizontalInside: BorderSide(color: Color(0xFFEDF3F5))),
              children: [
                TableRow(
                  decoration: const BoxDecoration(color: C.soft),
                  children: [
                    _cell('وجه المقارنة', ts(11.5, c: C.muted)),
                    for (final t in cols) _cell(t, ts(13, w: FontWeight.w700)),
                  ],
                ),
                for (final r in rows)
                  TableRow(children: [
                    _cell(r[0], ts(12.5, w: FontWeight.w700, h: 1.8)),
                    for (var i = 1; i < 5; i++) _cell(r[i], ts(12.5, c: C.muted, h: 1.8)),
                  ]),
              ],
            ),
          ),
        );
      }),
    );
  }
}

// ===================================================================
// OPTIONS: extras + roadmap
// ===================================================================
class OptionsSection extends StatelessWidget {
  final ScrollController controller;
  const OptionsSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        color: C.paper,
        padding: const EdgeInsets.only(bottom: 56),
        child: Contain(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(26, 26, 26, 14),
            decoration: cardBox(),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Head(
                eyebrow: tr('إجراءات تهيئة (عند الحاجة فقط)', 'Preparation steps, only if needed'),
                title: tr('خطوات إضافية قد يذكرها الطبيب أحياناً', 'Extra steps your doctor may mention'),
                size: 24,
              ),
              const SizedBox(height: 10),
              const Acc(items: [
                ['تطعيم العظم (Bone grafting)', 'عندما يكون سمك العظم أو ارتفاعه أقل من المطلوب لاحتضان الغرسة، قد يُضاف عظم داعم لتهيئة الموضع. يتم ذلك غالباً بالتخدير الموضعي، ويحدد الطبيب الحاجة والمدة بعد التصوير.'],
                ['رفع الجيب الأنفي (Sinus lift)', 'في الفك العلوي الخلفي قد يقترب الجيب الأنفي من موضع الزراعة، فيُرفع قاعه بلطف ويُضاف عظم ليتوفر ارتفاع كافٍ للغرسة.'],
                ['علاج وتهيئة اللثة مسبقاً', 'تُعالج التهابات اللثة وتُنظّف الأنسجة قبل الزراعة، لأن اللثة السليمة شرط أساسي لالتئام مستقر ونتيجة تدوم.'],
              ]),
              const SizedBox(height: 6),
              Text('الحاجة لأي إجراء تحضيري تُقرَّر فقط بعد الفحص والتصوير المقطعي.', style: ts(11.5, c: C.muted)),
              const SizedBox(height: 10),
            ]),
          ),
        ),
      ),
      RoadSection(controller: controller),
    ]);
  }
}

class RoadSection extends StatefulWidget {
  final ScrollController controller;
  const RoadSection({super.key, required this.controller});
  @override
  State<RoadSection> createState() => _RoadState();
}

class _RoadState extends State<RoadSection> {
  int active = 0;
  final GlobalKey _k = GlobalKey();
  static const items = [
    ['الاستشارة والفحص السريري', 'الزيارة الأولى · نحو 45 دقيقة'],
    ['التصوير ثلاثي الأبعاد والتخطيط', 'زيارة قصيرة · نحو 30 دقيقة'],
    ['التهيئة المسبقة (عند الحاجة فقط)', 'تُحدد بعد الفحص'],
    ['وضع الغرسة في موضعها', 'جلسة جراحية · تختلف حسب الحالة'],
    ['فترة الالتئام والاندماج العظمي', 'من أسابيع إلى أشهر'],
    ['الدعامة والتاج والمتابعة', 'جلسات حسب خطة الطبيب'],
  ];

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
    final ro = _k.currentContext?.findRenderObject();
    if (ro is! RenderBox || !ro.attached) return;
    final dy = ro.localToGlobal(Offset.zero).dy;
    final vh = MediaQuery.of(context).size.height;
    var p = (vh * .85 - dy) / (vh * .55);
    p = p < 0 ? 0 : (p > 1 ? 1 : p);
    final a = (p * 5).round();
    if (a != active) setState(() => active = a);
  }

  Widget _card(int i) {
    final on = i == active;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: GestureDetector(
          onTap: () => setState(() => active = i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            transform: Matrix4.translationValues(0, on ? -6 : 0, 0),
            constraints: const BoxConstraints(minHeight: 150),
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
            decoration: BoxDecoration(
              color: on ? Colors.white : const Color(0xFFF6FAFB),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: on ? C.btn : C.line),
              boxShadow: on
                  ? const [BoxShadow(color: Color(0x800A2B44), blurRadius: 36, offset: Offset(0, 20), spreadRadius: -22)]
                  : null,
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('0${i + 1}', style: ts(11, c: C.muted)),
              const SizedBox(height: 6),
              Text(items[i][0], style: ts(13.5, w: FontWeight.w700, h: 1.5)),
              const SizedBox(height: 8),
              Text(items[i][1], style: ts(11, c: C.muted, h: 1.6)),
            ]),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      key: _k,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Contain(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Head(
            eyebrow: tr('خارطة الطريق', 'Roadmap'),
            title: tr('ست محطات واضحة من البداية للنهاية', 'Six clear stops from start to finish'),
            lead: 'كل خطوة تأخذ وقتها الطبيعي، والمدد الزمنية الإجمالية تقديرية وتختلف من شخص لآخر.',
          ),
          const SizedBox(height: 40),
          LayoutBuilder(builder: (c, bc) {
            final w = math.max(920.0, bc.maxWidth);
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: w,
                child: Column(children: [
                  AspectRatio(
                    aspectRatio: 1000 / 190,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0, end: active / 5),
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeOut,
                      builder: (c, v, _) => CustomPaint(painter: RoadPainter(v, active)),
                    ),
                  ),
                  const SizedBox(height: 6),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [for (var i = 0; i < 6; i++) _card(i)],
                    ),
                  ),
                ]),
              ),
            );
          }),
        ]),
      ),
    );
  }
}

// ===================================================================
// RESULTS (before/after)
// ===================================================================
class ResultsSection extends StatefulWidget {
  const ResultsSection({super.key});
  @override
  State<ResultsSection> createState() => _ResultsState();
}

class _ResultsState extends State<ResultsSection> {
  String mode = 'single';
  double pos = .5;
  static const caps = {
    'single': 'تعويض فراغ سنّ خلفي مفرد بغرسة تيتانيوم وتاج خزفي متناسق.',
    'bridge': 'تعويض ثلاثة أسنان متجاورة بغرستين وجسر ثابت يوزع قوة المضغ.',
    'full': 'إعادة تأهيل الفك بأربع غرسات تحمل تركيبة ثابتة بست وحدات.',
  };
  static const tabs = {
    'single': 'حالة 01: زراعة سن مفرد',
    'bridge': 'حالة 02: جسر على غرسات',
    'full': 'حالة 03: دعم الفك الكامل',
  };

  Widget _tag(String t, bool dark) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        decoration: BoxDecoration(
          color: dark ? const Color(0xD9071B26) : C.accent,
          borderRadius: BorderRadius.circular(7),
          border: dark ? Border.all(color: const Color(0x26FFFFFF)) : null,
        ),
        child: Text(t, style: ts(11, w: FontWeight.w600, c: dark ? const Color(0xFFDBE9F1) : const Color(0xFF0A2236), h: 1.4)),
      );

  Widget _compare() {
    return LayoutBuilder(builder: (c, bc) {
      final w = bc.maxWidth;
      final ratio = w > 600 ? 16 / 7.2 : 4 / 3.4;
      void setFrom(double dx) => setState(() => pos = (dx / w).clamp(0.0, 1.0));
      return AspectRatio(
        aspectRatio: ratio,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapDown: (d) => setFrom(d.localPosition.dx),
              onHorizontalDragUpdate: (d) => setFrom(d.localPosition.dx),
              child: Stack(fit: StackFit.expand, children: [
                SceneView(key: ValueKey('b$mode'), mode: mode, stage: -1, loop: false),
                ClipRect(
                  clipper: InsetClipper(pos),
                  child: SceneView(key: ValueKey('a$mode'), mode: mode, stage: 5),
                ),
                Positioned(left: w * pos - .75, top: 0, bottom: 0, child: Container(width: 1.5, color: const Color(0xD9FFFFFF))),
                Positioned(
                  left: w * pos - 17,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: C.ink3,
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFFCFE3F2), width: 2),
                        boxShadow: const [BoxShadow(color: Color(0x66000000), blurRadius: 18, offset: Offset(0, 6))],
                      ),
                      child: const Icon(Icons.swap_horiz, size: 16, color: Colors.white),
                    ),
                  ),
                ),
                Positioned(left: 14, top: 14, child: _tag('قبل التعويض', true)),
                Positioned(right: 14, top: 14, child: _tag('بعد التعويض', false)),
              ]),
            ),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: C.paper,
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Contain(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.end, runSpacing: 18, spacing: 18, children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Head(
                eyebrow: tr('مقارنة توضيحية', 'Illustrative comparison'),
                title: tr('شاهد الفروقات التوضيحية قبل وبعد', 'See the illustrative before and after'),
                lead: 'تنقل بين الحالات واسحب المؤشر لمقارنة موضع الفقد مع التعويض النهائي في نماذج تشريحية بديلة.',
              ),
            ),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final e in tabs.entries)
                InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => setState(() => mode = e.key),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                    decoration: BoxDecoration(
                      color: mode == e.key ? C.btn : Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: mode == e.key ? C.btn : C.line),
                    ),
                    child: Text(e.value,
                        style: ts(12.5,
                            w: mode == e.key ? FontWeight.w700 : FontWeight.w500,
                            c: mode == e.key ? Colors.white : C.text)),
                  ),
                ),
            ]),
          ]),
          const SizedBox(height: 28),
          _compare(),
          const SizedBox(height: 12),
          Wrap(alignment: WrapAlignment.spaceBetween, spacing: 12, runSpacing: 6, children: [
            Text(caps[mode]!, style: ts(13, w: FontWeight.w700)),
            Text('اسحب المؤشر يميناً أو يساراً للمقارنة', style: ts(12, c: C.muted)),
          ]),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: cardBox(color: const Color(0xFFFBFDFD), r: 12),
            child: Text.rich(TextSpan(style: ts(12, c: C.muted), children: [
              const TextSpan(text: 'مشاهد تشريحية ثلاثية الأبعاد توضّح مراحل التعويض واستقرار الغرسات داخل العظم.\n'),
              TextSpan(text: 'ملاحظة مهمة: النتائج والمدة والتفاصيل تختلف حسب صحة الفك واللثة والالتزام بالعناية والمتابعة.', style: ts(12, w: FontWeight.w700)),
            ])),
          ),
        ]),
      ),
    );
  }
}

// ===================================================================
// CARE
// ===================================================================
class CareSection extends StatefulWidget {
  const CareSection({super.key});
  @override
  State<CareSection> createState() => _CareState();
}

class _CareState extends State<CareSection> {
  bool phone = false;

  Widget _box({required String eb, required String title, required Widget body, Color? bg, bool dark = false, bool shadow = false}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: dark ? null : (bg ?? const Color(0xFFF5F9FA)),
        gradient: dark ? const LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [C.ink3, C.ink]) : null,
        borderRadius: BorderRadius.circular(20),
        border: dark ? null : Border.all(color: C.line),
        boxShadow: shadow ? const [BoxShadow(color: Color(0x590A2B44), blurRadius: 50, offset: Offset(0, 24), spreadRadius: -34)] : null,
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(eb, style: ts(12, c: dark ? C.onInkMuted : C.muted)),
        const SizedBox(height: 2),
        Text(title, style: ts(19, w: FontWeight.w700, c: dark ? Colors.white : C.text)),
        const SizedBox(height: 16),
        body,
      ]),
    );
  }

  Widget _list(List<String> l, {String mark = 'tick', bool dark = false}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (var i = 0; i < l.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 11),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (mark == 'tick')
              Container(
                margin: const EdgeInsets.only(top: 2),
                width: 18,
                height: 18,
                decoration: BoxDecoration(color: C.soft, shape: BoxShape.circle, border: Border.all(color: const Color(0xFFB9CCD4))),
                child: const Icon(Icons.check, size: 11, color: C.btn),
              )
            else if (mark == 'num')
              Padding(padding: const EdgeInsets.only(top: 3), child: Text('0${i + 1}', style: ts(10.5, w: FontWeight.w700, c: C.btn)))
            else
              Container(
                  margin: const EdgeInsets.only(top: 9),
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(color: dark ? C.cyan : C.btn, shape: BoxShape.circle)),
            const SizedBox(width: 12),
            Expanded(child: Text(l[i], style: ts(13, c: mark == 'tick' ? C.text : (dark ? C.onInkMuted : C.muted)))),
          ]),
        ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final wide = wideOf(context, 900);
    final a = _box(
        eb: 'قبل أن تبدأ',
        title: 'نقاط نتحقق منها في الفحص',
        bg: Colors.white,
        shadow: true,
        body: _list(['كمية وكثافة العظم المتاحة', 'صحة اللثة والأنسجة المحيطة', 'الصحة العامة وقائمة الأدوية', 'توازن الإطباق وعادات الشد أو الصرير', 'مساحة التاج ومحاذاة الأسنان المجاورة']));
    final b = _box(
        eb: 'بعد وضع الغرسة',
        title: 'عناية هادئة في الأيام الأولى',
        body: _list(['الالتزام الدقيق بتعليمات الطبيب المكتوبة بعد الجلسة.', 'تنظيف الفم بلطف وتجنب لمس موضع الغرسة.', 'الحضور في مواعيد المراجعة لتقييم استقرار الالتئام.', 'تجنب التدخين حسب إرشادات الطبيب لدعم التعافي.'], mark: 'num'));
    final c = _box(
        eb: 'العناية طويلة المدى',
        title: 'روتين بسيط حول التاج',
        body: _list(['تنظيف يومي لطيف بالفرشاة حول التاج', 'استخدام الخيط أو فرشاة ما بين الأسنان حسب ما يناسب', 'زيارات فحص وتنظيف دورية لمتابعة اللثة والتاج'], mark: 'dot'));
    final d = _box(
        eb: 'تواصل معنا فوراً إذا لاحظت',
        title: 'علامات تستدعي مراجعة أقرب',
        dark: true,
        body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _list(['ألم يزداد مع الوقت بدلاً من أن يهدأ تدريجياً.', 'تورم أو احمرار مستمر قرب موضع الغرسة.', 'اهتزاز في التاج أو الدعامة أو شعور بارتخائهما.'], mark: 'dot', dark: true),
          const SizedBox(height: 8),
          Wrap(spacing: 10, runSpacing: 10, children: [
            Btn('اتصل بالعيادة', small: true, kind: BK.accent, onTap: () => setState(() => phone = !phone)),
            Btn('راسلنا واتساب', small: true, kind: BK.ghost, onTap: () => openUrl(kWa)),
          ]),
          if (phone)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: SelectableText('02 0000 0000', style: ts(13, w: FontWeight.w700, c: Colors.white))),
            ),
        ]));

    return Container(
      decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [C.paper, Color(0xFFEAF2F4)])),
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Contain(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Head(
            eyebrow: tr('إرشادات العناية والتهيئة', 'Care and preparation guidance'),
            title: tr('قبل البدء، بعد الإجراء، ومتى تتواصل معنا', 'Before you start, after the procedure, and when to contact us'),
            lead: 'معلومات إرشادية عامة لمساعدتك على الاستعداد والاهتمام الهادئ بموضع الزراعة.',
          ),
          const SizedBox(height: 40),
          if (wide) ...[
            IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Expanded(flex: 7, child: a),
              const SizedBox(width: 16),
              Expanded(flex: 5, child: b),
            ])),
            const SizedBox(height: 16),
            IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Expanded(flex: 5, child: c),
              const SizedBox(width: 16),
              Expanded(flex: 7, child: d),
            ])),
          ] else ...[
            a, const SizedBox(height: 16), b, const SizedBox(height: 16), c, const SizedBox(height: 16), d,
          ],
          const SizedBox(height: 18),
          Text('هذه المعلومات إرشادية عامة ولا تغني عن تعليمات طبيبك المعالج.', style: ts(11.5, c: C.muted)),
        ]),
      ),
    );
  }
}

// ===================================================================
// DOCTOR
// ===================================================================
class DoctorSection extends StatelessWidget {
  final VoidCallback onBook;
  const DoctorSection({super.key, required this.onBook});

  @override
  Widget build(BuildContext context) {
    final wide = wideOf(context, 900);
    final avatar = Container(
      width: 128,
      height: 128,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.white, spreadRadius: 6),
          BoxShadow(color: Color(0x800A2B44), blurRadius: 40, offset: Offset(0, 20), spreadRadius: -20),
        ],
      ),
      child: ClipOval(child: CustomPaint(painter: AvatarPainter())),
    );
    final quote = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Text('«نجاح أي خطة زراعة يبدأ بتخطيط صبور وإخبار المراجع بكل التفاصيل الواقعية قبل البداية.»',
            style: ts(wide ? 23 : 18, w: FontWeight.w700, h: 1.6)),
      ),
      const SizedBox(height: 12),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Text('متخصص في التخطيط الرقمي ثلاثي الأبعاد، والتعويضات المفردة والجسور، وإعادة تأهيل الفك الكامل بتناغم وظيفي وجمالي متكامل.',
            style: ts(14.5, c: C.muted)),
      ),
      const SizedBox(height: 12),
      Text('د. كريم الشامي', style: ts(14, w: FontWeight.w700)),
      Text('استشاري زراعة الأسنان والتركيبات · مجمع عيادات بسمة', style: ts(12.5, c: C.muted)),
    ]);
    final creds = [
      'زمالة زراعة الأسنان والتركيبات الثابتة',
      'استشاري مصنّف في التخصصات الصحية',
      'التخطيط الرقمي الموجه ثلاثي الأبعاد وتوازن الإطباق',
    ];
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFEAF2F5),
        border: Border.symmetric(horizontal: BorderSide(color: C.line)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Contain(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Head(
            eyebrow: tr('طبيب زراعة الأسنان', 'Implant dentist'),
            title: tr('دقة سريرية ووقت كافٍ لفهم كل تفصيل', 'Clinical precision and enough time to understand every detail'),
          ),
          const SizedBox(height: 36),
          wide
              ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [avatar, const SizedBox(width: 34), Expanded(child: quote)])
              : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [avatar, const SizedBox(height: 20), quote]),
          const SizedBox(height: 34),
          Container(
            padding: const EdgeInsets.only(top: 24),
            decoration: const BoxDecoration(border: Border(top: BorderSide(color: Color(0xFFCFDDE4)))),
            child: wide
                ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                    for (final t in creds)
                      Expanded(child: Padding(padding: const EdgeInsetsDirectional.only(end: 24), child: Text(t, style: ts(12, c: C.muted)))),
                    Btn('احجز استشارة مع العيادة', small: true, kind: BK.dark, icon: Icons.arrow_back, onTap: onBook),
                  ])
                : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    for (final t in creds) Padding(padding: const EdgeInsets.only(bottom: 10), child: Text(t, style: ts(12, c: C.muted))),
                    const SizedBox(height: 6),
                    Btn('احجز استشارة مع العيادة', small: true, kind: BK.dark, icon: Icons.arrow_back, onTap: onBook),
                  ]),
          ),
        ]),
      ),
    );
  }
}

// ===================================================================
// FAQ
// ===================================================================
class FaqSection extends StatelessWidget {
  const FaqSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      color: C.paper,
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Contain(
        child: Column(children: [
          Head(
            center: true,
            eyebrow: tr('أسئلة متكررة', 'Frequently asked'),
            title: tr('أسئلة شائعة عن زراعة الأسنان، بإجابات صريحة', 'Common questions about dental implants, answered plainly'),
            lead: 'توضيحات واقعية تساعدك تتخذ قرارك بارتياح.',
          ),
          const SizedBox(height: 34),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
              decoration: cardBox(),
              child: const Acc(items: [
                ['كيف أعرف إذا كانت زراعة الأسنان تناسبني؟', 'يحدد ذلك الفحص السريري والتصوير المقطعي لتقييم كثافة العظم وصحة اللثة والصحة العامة. بعدها يشرح الطبيب الخيارات المتاحة لحالتك.'],
                ['كم تستغرق رحلة الزراعة كاملة تقريباً؟', 'تختلف المدة من شخص لآخر، فقد تمتد من عدة أسابيع إلى بضعة أشهر اعتماداً على استجابة العظم وما إذا كانت هناك حاجة لإجراءات تهيئة مسبقة.'],
                ['ماذا لو لم يكن لدي عظم كافٍ في الفك؟', 'في كثير من الحالات يمكن تهيئة الموضع بتطعيم العظم أو رفع الجيب الأنفي قبل الزراعة. يحدد الطبيب ذلك بعد التصوير المقطعي.'],
                ['هل الإجراء مريح أم يسبب انزعاجاً؟', 'يتم الإجراء تحت تخدير موضعي، وغالباً يكون الإحساس بعده كإحساس ما بعد خلع سن مع مسكنات بسيطة وفق إرشادات الطبيب.'],
                ['كيف أعتني بالزراعة بعد تركيب التاج النهائي؟', 'بالتنظيف اليومي اللطيف حول التاج واستخدام الخيط أو فرشاة ما بين الأسنان، مع زيارات فحص وتنظيف دورية.'],
                ['هل يمكن للمدخنين أو أصحاب الأمراض المزمنة عمل زراعة؟', 'غالباً نعم بعد تقييم الحالة، لكن التدخين وبعض الأمراض غير المنضبطة قد تؤثر على الالتئام، لذلك يضع الطبيب خطة مناسبة ويطلب أحياناً ضبط الحالة أولاً.'],
                ['ما الفرق بين الزراعة والجسر التقليدي والطقم؟', 'الزراعة تعوّض الجذر ولا تعتمد على الأسنان المجاورة، أما الجسر التقليدي فيستند إليها بعد برد جزء منها، والطقم قابل للإزالة وقد يتحرك بمرور الوقت.'],
                ['ماذا أفعل لو شعرت لاحقاً باهتزاز أو ارتخاء في التاج؟', 'تواصل مع العيادة في أقرب وقت ولا تحاول إصلاحه بنفسك، فقد يكون السبب برغياً يحتاج شداً بسيطاً ويُحل غالباً بسهولة إذا عولج مبكراً.'],
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}

// ===================================================================
// BOOKING + FOOTER
// ===================================================================
class BookSection extends StatefulWidget {
  const BookSection({super.key});
  @override
  State<BookSection> createState() => _BookState();
}

class _BookState extends State<BookSection> {
  final nameC = TextEditingController();
  final phoneC = TextEditingController();
  final noteC = TextEditingController();
  String state = 'فقدان سن واحد';
  int time = 0;
  String msg = '';
  bool bad = false;

  @override
  void dispose() {
    nameC.dispose();
    phoneC.dispose();
    noteC.dispose();
    super.dispose();
  }

  OutlineInputBorder _ob(Color c) =>
      OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: c));

  InputDecoration _dec(String hint) => InputDecoration(
        hintText: hint,
        hintStyle: ts(13, c: const Color(0xFF6F8A97)),
        filled: true,
        fillColor: const Color(0x8C03121A),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: _ob(const Color(0x1FFFFFFF)),
        enabledBorder: _ob(const Color(0x1FFFFFFF)),
        focusedBorder: _ob(C.accent),
      );

  Widget _lbl(String t) => Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 6), child: Text(t, style: ts(12, w: FontWeight.w600, c: C.onInk)));

  void _submit() {
    final digits = phoneC.text.replaceAll(RegExp(r'[^0-9]'), '');
    setState(() {
      if (nameC.text.trim().isEmpty || digits.length < 8) {
        bad = true;
        msg = 'اكتب اسمك ورقم جوال صحيحاً ثم أعد المحاولة.';
      } else {
        bad = false;
        msg = 'شكراً ${nameC.text.trim()}، تم تسجيل طلبك في هذه النسخة التجريبية (لا يُرسل إلى أي جهة).';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final wide = wideOf(context, 900);
    final left = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Head(
        ink: true,
        eyebrow: tr('احجز استشارتك', 'Book your consultation'),
        title: tr('جاهز نراجع حالتك بهدوء ونشرح لك الخيارات؟', 'Ready to review your case calmly and explain your options?'),
        lead: 'اترك بياناتك السريعة أو تواصل عبر واتساب، وسينسق معك فريق عيادة زراعة الأسنان موعد فحصك واستشارتك.',
      ),
      const SizedBox(height: 24),
      Btn('مراسلة عبر واتساب', kind: BK.ghost, icon: Icons.chat_bubble_outline, onTap: () => openUrl(kWa)),
    ]);

    const times = ['صباحاً (10 ص – 2 م)', 'عصراً (2 م – 6 م)', 'مساءً (6 م – 10 م)'];
    final form = Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: const Color(0x0FFFFFFF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0x1FFFFFFF)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('طلب استشارة زراعة أسنان', style: ts(17, w: FontWeight.w700, c: Colors.white)),
        _lbl('الاسم الكريم'),
        TextField(controller: nameC, style: ts(13, c: Colors.white), decoration: _dec('اكتب اسمك')),
        _lbl('رقم الجوال'),
        TextField(
            controller: phoneC,
            keyboardType: TextInputType.phone,
            textDirection: TextDirection.ltr,
            style: ts(13, c: Colors.white),
            decoration: _dec('01X XXX XXXX')),
        _lbl('وضعك الحالي'),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
              color: const Color(0x8C03121A),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0x1FFFFFFF))),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: state,
              isExpanded: true,
              dropdownColor: C.ink2,
              iconEnabledColor: Colors.white,
              style: ts(13, c: Colors.white),
              items: ['فقدان سن واحد', 'فقدان عدة أسنان', 'فقدان معظم الأسنان', 'غير متأكد']
                  .map((s) => DropdownMenuItem<String>(value: s, child: Text(s)))
                  .toList(),
              onChanged: (v) => setState(() => state = v ?? state),
            ),
          ),
        ),
        _lbl('ملاحظة مختصرة (اختياري)'),
        TextField(
            controller: noteC,
            minLines: 3,
            maxLines: 5,
            style: ts(13, c: Colors.white),
            decoration: _dec('يمكنك كتابة أي تفاصيل تود مشاركتها مع الطبيب مسبقاً.')),
        _lbl('الوقت المفضل للزيارة'),
        Row(children: [
          for (var i = 0; i < 3; i++)
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.only(end: i < 2 ? 8 : 0),
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => setState(() => time = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                    decoration: BoxDecoration(
                      color: time == i ? const Color(0x298FB6F2) : const Color(0x6603121A),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: time == i ? C.accent : const Color(0x24FFFFFF)),
                    ),
                    child: Text(times[i],
                        textAlign: TextAlign.center,
                        style: ts(11.5, w: time == i ? FontWeight.w700 : FontWeight.w400, c: time == i ? Colors.white : C.onInkMuted, h: 1.4)),
                  ),
                ),
              ),
            ),
        ]),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: Material(
            color: C.accent,
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: _submit,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Center(child: Text('أرسل طلب الاستشارة', style: ts(13.5, w: FontWeight.w700, c: const Color(0xFF0A2236)))),
              ),
            ),
          ),
        ),
        if (msg.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 14),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: bad ? const Color(0x1FFF9696) : const Color(0x1F35D1C4),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: bad ? const Color(0x80FF9696) : const Color(0x6635D1C4)),
            ),
            child: Text(msg, style: ts(12.5, c: bad ? const Color(0xFFFFD2D2) : const Color(0xFFCDF5F0))),
          ),
      ]),
    );

    return InkBand(
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Contain(
        child: wide
            ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                Expanded(child: left),
                const SizedBox(width: 56),
                Expanded(child: form),
              ])
            : Column(children: [left, const SizedBox(height: 28), form]),
      ),
    );
  }
}

class FooterBar extends StatelessWidget {
  const FooterBar({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      color: C.ink,
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: Contain(
        child: Wrap(alignment: WrapAlignment.spaceBetween, spacing: 16, runSpacing: 8, children: [
          Text('© بسمة لزراعة الأسنان', style: ts(12, c: C.onInkMuted)),
          Text('المحتوى والأسماء والأرقام في هذه الصفحة تجريبية، استبدلها ببيانات العيادة الفعلية.', style: ts(12, c: C.onInkMuted)),
        ]),
      ),
    );
  }
}
