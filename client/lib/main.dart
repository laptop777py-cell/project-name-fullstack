import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const ProjectApp());

class ProjectApp extends StatefulWidget {
  const ProjectApp({super.key});
  @override
  State<ProjectApp> createState() => _ProjectAppState();
}

class _ProjectAppState extends State<ProjectApp> {
  ThemeMode mode = ThemeMode.dark;
  void toggleTheme() => setState(() => mode =
      mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF8B7CFF);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PROJECT_NAME',
      themeMode: mode,
      theme: ThemeData(
        useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: seed),
        scaffoldBackgroundColor: const Color(0xFFF5F4FA),
        cardTheme: CardThemeData(color: Colors.white, elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22))),
      ),
      darkTheme: ThemeData(
        useMaterial3: true, brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
        scaffoldBackgroundColor: const Color(0xFF101018),
        cardTheme: CardThemeData(color: const Color(0xFF1B1A27), elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22))),
      ),
      home: HomeShell(onToggleTheme: toggleTheme, isDark: mode == ThemeMode.dark),
    );
  }
}

class Habit {
  Habit(this.title, this.subtitle, this.icon, this.color, {this.done = false});
  final String title, subtitle;
  final IconData icon;
  final Color color;
  bool done;
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.onToggleTheme, required this.isDark});
  final VoidCallback onToggleTheme;
  final bool isDark;
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int tab = 0;
  final habits = <Habit>[
    Habit('Move your body', '20 min · Fitness', Icons.directions_run_rounded, Color(0xFF8B7CFF)),
    Habit('Read 10 pages', '10 min · Learning', Icons.auto_stories_rounded, Color(0xFF35B99A)),
    Habit('Drink water', '2 of 8 glasses · Health', Icons.water_drop_rounded, Color(0xFF58A8E8)),
    Habit('Plan tomorrow', '5 min · Mindset', Icons.edit_note_rounded, Color(0xFFFFA85C)),
  ];
  final tasks = <String>['Review today’s priorities', 'Prepare a healthy lunch'];
  final completedTasks = <bool>[false, false];

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 760;
    final pages = [
      _dashboard(),
      _HabitsPage(habits: habits, changed: () => setState(() {})),
      _FocusPage(),
      _TasksPage(tasks: tasks, completed: completedTasks, changed: () => setState(() {})),
      _ProfilePage(onTheme: widget.onToggleTheme, isDark: widget.isDark),
    ];
    return Scaffold(
      body: SafeArea(child: Row(children: [
        if (wide) NavigationRail(
          selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab = v),
          labelType: NavigationRailLabelType.all,
          destinations: const [
            NavigationRailDestination(icon: Icon(Icons.grid_view_rounded), label: Text('Today')),
            NavigationRailDestination(icon: Icon(Icons.check_circle_outline), label: Text('Habits')),
            NavigationRailDestination(icon: Icon(Icons.timer_outlined), label: Text('Focus')),
            NavigationRailDestination(icon: Icon(Icons.task_alt), label: Text('Tasks')),
            NavigationRailDestination(icon: Icon(Icons.person_outline), label: Text('Profile')),
          ],
        ),
        Expanded(child: IndexedStack(index: tab, children: pages)),
      ])),
      bottomNavigationBar: wide ? null : NavigationBar(
        selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Today'),
          NavigationDestination(icon: Icon(Icons.check_circle_outline), label: 'Habits'),
          NavigationDestination(icon: Icon(Icons.timer_outlined), label: 'Focus'),
          NavigationDestination(icon: Icon(Icons.task_alt), label: 'Tasks'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'You'),
        ],
      ),
    );
  }

  Widget _dashboard() {
    final done = habits.where((h) => h.done).length;
    return _PageFrame(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('SATURDAY, DECEMBER 5', style: TextStyle(letterSpacing: 1.4, fontSize: 11, fontWeight: FontWeight.w700, color: Colors.grey)),
          SizedBox(height: 7), Text('Make today count.', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
        ])),
        CircleAvatar(backgroundColor: const Color(0xFF8B7CFF).withOpacity(.18),
          child: const Icon(Icons.auto_awesome, color: Color(0xFF9B8DFF))),
      ]),
      const SizedBox(height: 22),
      _HeroCard(done: done, total: habits.length),
      const SizedBox(height: 24),
      _SectionTitle('Your daily habits', action: 'See all', onTap: () => setState(() => tab = 1)),
      const SizedBox(height: 12),
      ...habits.take(3).map((h) => _HabitTile(habit: h, onTap: () => setState(() => h.done = !h.done))),
      const SizedBox(height: 18),
      _SectionTitle('A little momentum', action: 'Focus', onTap: () => setState(() => tab = 2)),
      const SizedBox(height: 12),
      Card(child: Padding(padding: const EdgeInsets.all(18), child: Row(children: [
        Container(width: 48, height: 48, decoration: BoxDecoration(color: const Color(0xFF35B99A).withOpacity(.15), borderRadius: BorderRadius.circular(15)),
          child: const Icon(Icons.bolt_rounded, color: Color(0xFF35B99A), size: 27)),
        const SizedBox(width: 13), const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('One focused session', style: TextStyle(fontWeight: FontWeight.w700)),
          SizedBox(height: 4), Text('Give one important thing your attention.', style: TextStyle(color: Colors.grey, fontSize: 12)),
        ])),
        const Icon(Icons.arrow_forward_ios_rounded, size: 15),
      ]))),
    ]));
  }
}

class _PageFrame extends StatelessWidget {
  const _PageFrame({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Center(child: ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 900),
    child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 28), child: child)));
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.done, required this.total});
  final int done, total;
  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : done / total;
    return Container(
      width: double.infinity, padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(colors: [Color(0xFF6557C8), Color(0xFF9A78E8)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        boxShadow: [BoxShadow(color: const Color(0xFF7767D8).withOpacity(.24), blurRadius: 24, offset: const Offset(0, 12))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [const Expanded(child: Text('DAILY MOMENTUM', style: TextStyle(color: Colors.white70, fontSize: 11, letterSpacing: 1.5, fontWeight: FontWeight.w700)),
          const Icon(Icons.stars_rounded, color: Colors.white70)]),
        const SizedBox(height: 12),
        Text('$done of $total', style: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800)),
        const Text('habits completed today', style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 18),
        ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: progress, minHeight: 9, backgroundColor: Colors.white24, color: Colors.white)),
        const SizedBox(height: 10),
        Text('${(progress * 100).round()}% complete · Every small action adds up.', style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ]),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.action, this.onTap});
  final String title; final String? action; final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => Row(children: [
    Expanded(child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800))),
    if (action != null) TextButton(onPressed: onTap, child: Text(action!)),
  ]);
}

class _HabitTile extends StatelessWidget {
  const _HabitTile({required this.habit, required this.onTap});
  final Habit habit; final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(margin: const EdgeInsets.only(bottom: 9), child: ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
    leading: Container(width: 43, height: 43, decoration: BoxDecoration(color: habit.color.withOpacity(.15), borderRadius: BorderRadius.circular(14)),
      child: Icon(habit.icon, color: habit.color)),
    title: Text(habit.title, style: const TextStyle(fontWeight: FontWeight.w700)),
    subtitle: Text(habit.subtitle, style: const TextStyle(fontSize: 12)),
    trailing: Checkbox(value: habit.done, onChanged: (_) => onTap(), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6))),
    onTap: onTap,
  ));
}

class _HabitsPage extends StatelessWidget {
  const _HabitsPage({required this.habits, required this.changed});
  final List<Habit> habits; final VoidCallback changed;
  @override
  Widget build(BuildContext context) => _PageFrame(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('Your habits', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
    const SizedBox(height: 6), const Text('Build consistency one repeatable action at a time.', style: TextStyle(color: Colors.grey)),
    const SizedBox(height: 22),
    ...habits.map((h) => _HabitTile(habit: h, onTap: () { h.done = !h.done; changed(); })),
    const SizedBox(height: 12),
    const Text('Tip: start small. A habit that is easy to repeat is easier to sustain.', style: TextStyle(color: Colors.grey, height: 1.5)),
  ]));
}

class _FocusPage extends StatefulWidget { @override State<_FocusPage> createState() => _FocusPageState(); }
class _FocusPageState extends State<_FocusPage> {
  static const int initial = 25 * 60;
  int seconds = initial; Timer? timer; bool running = false;
  String get clock => '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
  void start() {
    if (running) return;
    setState(() => running = true);
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (seconds <= 1) { t.cancel(); setState(() { seconds = 0; running = false; }); }
      else { setState(() => seconds--); }
    });
  }
  void reset() { timer?.cancel(); setState(() { seconds = initial; running = false; }); }
  @override void dispose() { timer?.cancel(); super.dispose(); }
  @override Widget build(BuildContext context) => _PageFrame(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('Deep focus', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
    const SizedBox(height: 6), const Text('One task. One session. No rush.', style: TextStyle(color: Colors.grey)),
    const SizedBox(height: 34),
    Center(child: Container(width: 260, height: 260, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFF8B7CFF).withOpacity(.3), width: 12)),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Icon(Icons.spa_rounded, color: Color(0xFF9B8DFF), size: 28),
        const SizedBox(height: 12), Text(clock, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w800, fontFeatures: [])),
        Text(running ? 'STAY IN THE FLOW' : '25 MIN SESSION', style: const TextStyle(color: Colors.grey, fontSize: 10, letterSpacing: 1.4)),
      ]))),
    const SizedBox(height: 30),
    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      OutlinedButton.icon(onPressed: reset, icon: const Icon(Icons.refresh), label: const Text('Reset')),
      const SizedBox(width: 12),
      FilledButton.icon(onPressed: seconds == 0 ? reset : (running ? () { timer?.cancel(); setState(() => running = false); } : start),
        icon: Icon(running ? Icons.pause_rounded : Icons.play_arrow_rounded), label: Text(running ? 'Pause' : 'Start'),
        style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 15))),
    ]),
  ]));
}

class _TasksPage extends StatefulWidget {
  const _TasksPage({required this.tasks, required this.completed, required this.changed});
  final List<String> tasks; final List<bool> completed; final VoidCallback changed;
  @override State<_TasksPage> createState() => _TasksPageState();
}
class _TasksPageState extends State<_TasksPage> {
  final controller = TextEditingController();
  void add() {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    widget.tasks.add(value); widget.completed.add(false); controller.clear(); widget.changed();
  }
  @override void dispose() { controller.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) => _PageFrame(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('Tasks', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
    const SizedBox(height: 6), const Text('Keep the next action clear and manageable.', style: TextStyle(color: Colors.grey)),
    const SizedBox(height: 20),
    Row(children: [Expanded(child: TextField(controller: controller, onSubmitted: (_) => add(),
      decoration: InputDecoration(hintText: 'Add a task', filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none)))),
      const SizedBox(width: 8), IconButton.filled(onPressed: add, icon: const Icon(Icons.add))]),
    const SizedBox(height: 16),
    ...List.generate(widget.tasks.length, (i) => Card(child: CheckboxListTile(
      value: widget.completed[i], onChanged: (v) { widget.completed[i] = v ?? false; widget.changed(); },
      title: Text(widget.tasks[i], style: TextStyle(decoration: widget.completed[i] ? TextDecoration.lineThrough : null)),
      controlAffinity: ListTileControlAffinity.leading))),
  ]));
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage({required this.onTheme, required this.isDark});
  final VoidCallback onTheme; final bool isDark;
  @override Widget build(BuildContext context) => _PageFrame(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('Your space', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
    const SizedBox(height: 6), const Text('Make the experience work for you.', style: TextStyle(color: Colors.grey)),
    const SizedBox(height: 22),
    Card(child: SwitchListTile(title: const Text('Dark appearance'), subtitle: const Text('Choose a comfortable display'), value: isDark, onChanged: (_) => onTheme(), secondary: const Icon(Icons.dark_mode_outlined))),
    const SizedBox(height: 10),
    const Card(child: ListTile(leading: Icon(Icons.shield_outlined), title: Text('Privacy first'), subtitle: Text('Your data stays on this device in this MVP.'))),
    const Card(child: ListTile(leading: Icon(Icons.info_outline), title: Text('About this build'), subtitle: Text('Early access · Version 0.1.0'))),
  ]));
}
