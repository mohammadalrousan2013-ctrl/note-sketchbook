import 'package:flutter/material.dart';

void main() => runApp(const NoteSketchbookApp());

const navy = Color(0xFF14283C);
const turquoise = Color(0xFF19B7B0);

class NoteSketchbookApp extends StatelessWidget {
  const NoteSketchbookApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Note & Sketchbook',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: turquoise, primary: navy, secondary: turquoise),
      scaffoldBackgroundColor: const Color(0xFFF7F9FC),
    ),
    home: const HomeScreen(),
  );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  final notebooks = <String>['My First Notebook', 'Study Notes', 'Ideas & Sketches'];

  void addNotebook() {
    final c = TextEditingController();
    showDialog<void>(context: context, builder: (context) => AlertDialog(
      title: const Text('New notebook'),
      content: TextField(controller: c, autofocus: true, decoration: const InputDecoration(hintText: 'Notebook name')),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(onPressed: () {
          if (c.text.trim().isNotEmpty) setState(() => notebooks.insert(0, c.text.trim()));
          Navigator.pop(context);
        }, child: const Text('Create')),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [_dashboard(), const PlannerScreen(), const ToolsScreen()];
    return Scaffold(
      appBar: AppBar(
        title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('NOTE & SKETCHBOOK', style: TextStyle(fontSize: 12, letterSpacing: 1.4, fontWeight: FontWeight.w800, color: turquoise)),
          Text('Your creative workspace', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
        ]),
      ),
      body: pages[tab],
      floatingActionButton: tab == 0 ? FloatingActionButton.extended(
        onPressed: addNotebook, backgroundColor: navy, foregroundColor: Colors.white,
        icon: const Icon(Icons.add), label: const Text('New notebook'),
      ) : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Notebooks'),
          NavigationDestination(icon: Icon(Icons.calendar_month_outlined), label: 'Planner'),
          NavigationDestination(icon: Icon(Icons.grid_view_outlined), label: 'Tools'),
        ],
      ),
    );
  }

  Widget _dashboard() => ListView(
    padding: const EdgeInsets.fromLTRB(18, 12, 18, 100),
    children: [
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [navy, Color(0xFF24506A)]),
          borderRadius: BorderRadius.circular(24),
        ),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('WRITE. DRAW. PLAN.', style: TextStyle(color: Color(0xFF77E2DB), fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          SizedBox(height: 10),
          Text('Everything starts\nwith a blank page.', style: TextStyle(color: Colors.white, fontSize: 25, height: 1.15, fontWeight: FontWeight.w800)),
          SizedBox(height: 12),
          Text('Your ideas, notes and sketches in one place.', style: TextStyle(color: Colors.white70)),
        ]),
      ),
      const SizedBox(height: 24),
      const Text('Quick access', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: navy)),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(child: _QuickCard(icon: Icons.draw_outlined, title: 'Sketch', subtitle: 'Open canvas', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SketchScreen())))),
        const SizedBox(width: 12),
        Expanded(child: _QuickCard(icon: Icons.checklist, title: 'Plan', subtitle: 'Daily tasks', onTap: () => setState(() => tab = 1))),
      ]),
      const SizedBox(height: 24),
      const Text('My notebooks', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: navy)),
      const SizedBox(height: 8),
      ...notebooks.map((name) => Card(
        elevation: 0, color: Colors.white, margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(
          leading: const CircleAvatar(backgroundColor: Color(0xFFE1F5F3), child: Icon(Icons.menu_book, color: navy)),
          title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: const Text('Notebook • Ready to edit'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SketchScreen(title: name))),
        ),
      )),
    ],
  );
}

class _QuickCard extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  const _QuickCard({required this.icon, required this.title, required this.subtitle, required this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap, borderRadius: BorderRadius.circular(18),
    child: Ink(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE7EDF2))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: turquoise, size: 28), const SizedBox(height: 14),
        Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
        Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 12)),
      ]),
    ),
  );
}

enum DrawTool { pen, highlighter, eraser }
class Stroke {
  final List<Offset> points;
  final Color color;
  final double width;
  final DrawTool tool;
  Stroke(this.points, this.color, this.width, this.tool);
}

class SketchScreen extends StatefulWidget {
  final String title;
  const SketchScreen({super.key, this.title = 'New sketch'});
  @override
  State<SketchScreen> createState() => _SketchScreenState();
}

class _SketchScreenState extends State<SketchScreen> {
  final strokes = <Stroke>[];
  final undone = <Stroke>[];
  DrawTool tool = DrawTool.pen;
  Color ink = navy;
  double width = 3;
  Stroke? current;

  void start(Offset p) => setState(() => current = Stroke([p], tool == DrawTool.eraser ? const Color(0xFFFFFEFC) : ink, tool == DrawTool.highlighter ? width * 3 : width, tool));
  void move(Offset p) { if (current != null) setState(() => current!.points.add(p)); }
  void finish() { if (current != null) setState(() { strokes.add(current!); current = null; undone.clear(); }); }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.w800)),
      actions: [
        IconButton(tooltip: 'Undo', onPressed: strokes.isEmpty ? null : () => setState(() => undone.add(strokes.removeLast())), icon: const Icon(Icons.undo)),
        IconButton(tooltip: 'Redo', onPressed: undone.isEmpty ? null : () => setState(() => strokes.add(undone.removeLast())), icon: const Icon(Icons.redo)),
        IconButton(tooltip: 'Clear', onPressed: () => setState(() { strokes.clear(); undone.clear(); }), icon: const Icon(Icons.delete_outline)),
      ],
    ),
    body: Column(children: [
      Material(color: Colors.white, child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        child: Wrap(alignment: WrapAlignment.spaceAround, crossAxisAlignment: WrapCrossAlignment.center, children: [
          _toolButton(Icons.edit, DrawTool.pen, 'Pen'),
          _toolButton(Icons.highlight, DrawTool.highlighter, 'Highlighter'),
          _toolButton(Icons.auto_fix_normal, DrawTool.eraser, 'Eraser'),
          IconButton(tooltip: 'Color', onPressed: chooseColor, icon: Icon(Icons.circle, color: ink)),
          SizedBox(width: 110, child: Slider(value: width, min: 1, max: 12, onChanged: (v) => setState(() => width = v))),
        ]),
      )),
      Expanded(child: Container(color: const Color(0xFFFFFEFC), child: LayoutBuilder(builder: (context, box) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onPanStart: (d) => start(d.localPosition),
        onPanUpdate: (d) => move(d.localPosition),
        onPanEnd: (_) => finish(),
        child: CustomPaint(size: Size(box.maxWidth, box.maxHeight), painter: SketchPainter([...strokes, if (current != null) current!])),
      )))),
      const Padding(padding: EdgeInsets.all(9), child: Text('Sketch canvas preview • Persistent notebook storage is being added next.', style: TextStyle(fontSize: 11, color: Colors.black54))),
    ]),
  );

  Widget _toolButton(IconData icon, DrawTool value, String label) => IconButton(
    tooltip: label, onPressed: () => setState(() => tool = value),
    style: IconButton.styleFrom(backgroundColor: tool == value ? const Color(0xFFDDF5F2) : Colors.transparent),
    icon: Icon(icon, color: tool == value ? turquoise : navy),
  );

  void chooseColor() {
    const colors = [navy, Colors.black, Colors.blue, Colors.red, Colors.green, Colors.purple, Colors.orange];
    showModalBottomSheet<void>(context: context, builder: (context) => Padding(
      padding: const EdgeInsets.all(20),
      child: Wrap(spacing: 18, runSpacing: 18, children: colors.map((c) => InkWell(
        onTap: () { setState(() => ink = c); Navigator.pop(context); },
        child: CircleAvatar(backgroundColor: c, radius: 22),
      )).toList()),
    ));
  }
}

class SketchPainter extends CustomPainter {
  final List<Stroke> strokes;
  SketchPainter(this.strokes);
  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()..color = const Color(0xFFF0F2F4)..strokeWidth = .5;
    for (double x = 0; x < size.width; x += 28) { canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid); }
    for (double y = 0; y < size.height; y += 28) { canvas.drawLine(Offset(0, y), Offset(size.width, y), grid); }
    for (final s in strokes) {
      if (s.points.isEmpty) continue;
      final p = Paint()
        ..color = s.tool == DrawTool.highlighter ? s.color.withValues(alpha: .28) : s.color
        ..strokeWidth = s.width..strokeCap = StrokeCap.round..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;
      if (s.points.length == 1) {
        canvas.drawCircle(s.points.first, s.width / 2, p..style = PaintingStyle.fill);
      } else {
        final path = Path()..moveTo(s.points.first.dx, s.points.first.dy);
        for (final point in s.points.skip(1)) { path.lineTo(point.dx, point.dy); }
        canvas.drawPath(path, p);
      }
    }
  }
  @override
  bool shouldRepaint(covariant SketchPainter oldDelegate) => true;
}

class PlannerScreen extends StatefulWidget {
  const PlannerScreen({super.key});
  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}
class _PlannerScreenState extends State<PlannerScreen> {
  final tasks = <String>['Review today’s notes', 'Plan tomorrow'];
  final done = <bool>[false, false];

  void addTask() {
    final c = TextEditingController();
    showDialog<void>(context: context, builder: (context) => AlertDialog(
      title: const Text('Add task'),
      content: TextField(controller: c, autofocus: true, decoration: const InputDecoration(hintText: 'What needs to be done?')),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(onPressed: () {
          if (c.text.trim().isNotEmpty) setState(() { tasks.add(c.text.trim()); done.add(false); });
          Navigator.pop(context);
        }, child: const Text('Add')),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const Text('Daily Planner', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: navy)),
    const SizedBox(height: 6),
    Text(DateTime.now().toLocal().toString().split(' ').first, style: const TextStyle(color: Colors.black54)),
    const SizedBox(height: 18),
    FilledButton.icon(onPressed: addTask, icon: const Icon(Icons.add), label: const Text('Add task')),
    const SizedBox(height: 12),
    ...List.generate(tasks.length, (i) => Card(elevation: 0, child: CheckboxListTile(
      value: done[i], onChanged: (v) => setState(() => done[i] = v ?? false),
      title: Text(tasks[i], style: TextStyle(decoration: done[i] ? TextDecoration.lineThrough : null)),
      controlAffinity: ListTileControlAffinity.leading,
    ))),
  ]);
}

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const Text('Workspace tools', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: navy)),
    const SizedBox(height: 14),
    _item(context, Icons.picture_as_pdf_outlined, 'PDF Library', 'Import and annotate documents'),
    _item(context, Icons.image_outlined, 'My Images', 'Images and visual references'),
    _item(context, Icons.cloud_outlined, 'Backup & Sync', 'Local backup and cloud synchronization'),
    _item(context, Icons.dashboard_customize_outlined, 'Page Templates', 'Ruled, grid, dotted and blank pages'),
  ]);
  Widget _item(BuildContext context, IconData icon, String title, String subtitle) => Card(
    elevation: 0, child: ListTile(
      leading: Icon(icon, color: turquoise, size: 28), title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle), trailing: const Icon(Icons.chevron_right),
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$title is planned for the next build.'))),
    ),
  );
}
