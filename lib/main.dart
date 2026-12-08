import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'core.dart';
import 'journey.dart';
import 'sections.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isEn,
      builder: (context, en, _) => MaterialApp(
        title: 'بسمة لزراعة الأسنان',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: kFont,
          scaffoldBackgroundColor: C.paper,
          colorScheme: ColorScheme.fromSeed(seedColor: C.btn),
        ),
        builder: (context, child) => Directionality(
          textDirection: en ? TextDirection.ltr : TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        ),
        // المفتاح يعيد بناء الصفحة عند تبديل اللغة (يرجع للأعلى)
        home: HomePage(key: ValueKey<bool>(en)),
      ),
    );
  }
}

const double kHeaderH = 102;

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController sc = ScrollController();
  final List<GlobalKey> keys = List.generate(8, (_) => GlobalKey());
  final ValueNotifier<int> active = ValueNotifier<int>(0);
  final ValueNotifier<double> prog = ValueNotifier<double>(0);

  static const labels = [
    ['نظرة عامة', 'Overview'],
    ['الرحلة', 'Journey'],
    ['حالتك', 'Your case'],
    ['التركيب', 'Anatomy'],
    ['الخيارات', 'Options'],
    ['النتائج', 'Results'],
    ['الأسئلة', 'FAQ'],
    ['احجز', 'Book'],
  ];

  @override
  void initState() {
    super.initState();
    sc.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _onScroll());
  }

  @override
  void dispose() {
    sc.dispose();
    active.dispose();
    prog.dispose();
    super.dispose();
  }

  double? _dy(int i) {
    final ro = keys[i].currentContext?.findRenderObject();
    if (ro is! RenderBox || !ro.attached) return null;
    return ro.localToGlobal(Offset.zero).dy;
  }

  void _onScroll() {
    if (!sc.hasClients || !mounted) return;
    final vh = MediaQuery.of(context).size.height;
    final max = sc.position.maxScrollExtent;
    prog.value = max > 0 ? math.min(1.0, math.max(0.0, sc.offset / max)) : 0.0;
    var cur = 0;
    for (var i = 0; i < keys.length; i++) {
      final d = _dy(i);
      if (d != null && d <= kHeaderH + vh * .25) cur = i;
    }
    if (active.value != cur) active.value = cur;
  }

  void go(int i) {
    final d = _dy(i);
    if (d == null || !sc.hasClients) return;
    final target = (sc.offset + d - kHeaderH).clamp(0.0, sc.position.maxScrollExtent);
    sc.animateTo(target, duration: const Duration(milliseconds: 650), curve: Curves.easeInOut);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
        SingleChildScrollView(
          controller: sc,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const SizedBox(height: kHeaderH),
            KeyedSubtree(key: keys[0], child: HeroSection(onBook: () => go(7))),
            KeyedSubtree(key: keys[1], child: JourneySection(controller: sc, headerH: kHeaderH)),
            KeyedSubtree(key: keys[2], child: QuizSection(onBook: () => go(7))),
            KeyedSubtree(key: keys[3], child: const InstallSection()),
            KeyedSubtree(key: keys[4], child: OptionsSection(controller: sc)),
            KeyedSubtree(key: keys[5], child: const ResultsSection()),
            const CareSection(),
            DoctorSection(onBook: () => go(7)),
            KeyedSubtree(key: keys[6], child: const FaqSection()),
            KeyedSubtree(key: keys[7], child: const BookSection()),
            const FooterBar(),
          ]),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: _Header(active: active, prog: prog, onGo: go),
        ),
      ]),
    );
  }
}

class _Header extends StatelessWidget {
  final ValueNotifier<int> active;
  final ValueNotifier<double> prog;
  final void Function(int) onGo;
  const _Header({required this.active, required this.prog, required this.onGo});

  @override
  Widget build(BuildContext context) {
    final wide = wideOf(context);
    return blurBox(
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xE6FFFFFF),
          border: Border(bottom: BorderSide(color: C.line)),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          // شريط التقدم
          SizedBox(
            height: 2,
            child: ValueListenableBuilder<double>(
              valueListenable: prog,
              builder: (c, p, _) => Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: p,
                  child: Container(
                    decoration: const BoxDecoration(
                        gradient: LinearGradient(colors: [C.cyan, C.accent])),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 56,
            child: Contain(
              child: Row(children: [
                InkWell(
                  onTap: () => onGo(0),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.sentiment_satisfied_alt_outlined, size: 26, color: C.btn),
                    const SizedBox(width: 8),
                    Text(tr('بسمة', 'Basma'), style: ts(20, w: FontWeight.w700, c: C.btn, h: 1.2)),
                  ]),
                ),
                if (wide) ...[
                  const SizedBox(width: 28),
                  for (final n in [
                    [tr('الرئيسية', 'Home'), 0],
                    [tr('العيادات', 'Clinics'), 1],
                    [tr('عن بسمة', 'About'), 5],
                    [tr('تواصل معنا', 'Contact'), 7],
                  ])
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 22),
                      child: InkWell(
                        onTap: () => onGo(n[1] as int),
                        child: Text(n[0] as String,
                            style: ts(13, c: n[1] == 1 ? C.text : C.muted, w: n[1] == 1 ? FontWeight.w600 : FontWeight.w400)),
                      ),
                    ),
                ],
                const Spacer(),
                InkWell(
                  borderRadius: BorderRadius.circular(9),
                  onTap: () => isEn.value = !isEn.value,
                  child: Container(
                    width: 40,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(color: C.line),
                    ),
                    child: Text(isEn.value ? 'ع' : 'EN', style: ts(11.5, w: FontWeight.w700, h: 1.2)),
                  ),
                ),
                const SizedBox(width: 10),
                Btn(tr('احجز موعدك', 'Book now'), small: true, kind: BK.dark, onTap: () => onGo(7)),
              ]),
            ),
          ),
          Container(
            height: 43,
            decoration: const BoxDecoration(border: Border(top: BorderSide(color: Color(0xFFEDF3F5)))),
            child: Contain(
              child: ValueListenableBuilder<int>(
                valueListenable: active,
                builder: (c, a, _) => SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(children: [
                    for (var i = 0; i < 8; i++)
                      InkWell(
                        onTap: () => onGo(i),
                        child: Container(
                          height: 43,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            border: Border(
                                bottom: BorderSide(color: i == a ? C.cyan : Colors.transparent, width: 2)),
                          ),
                          child: Text(tr(_HomePageState.labels[i][0], _HomePageState.labels[i][1]),
                              style: ts(12.5,
                                  w: i == a ? FontWeight.w700 : FontWeight.w400,
                                  c: i == a ? C.text : C.muted,
                                  h: 1.2)),
                        ),
                      ),
                  ]),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
