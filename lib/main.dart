import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const NoteSketchbook());

const bg = Color(0xFFF4F3EF);
const dark = Color(0xFF18242B);
const teal = Color(0xFF47B7AA);
const ink = Color(0xFF252B30);
const muted = Color(0xFF858D91);

class NoteSketchbook extends StatelessWidget {
  const NoteSketchbook({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Note & Sketchbook', debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(seedColor: teal, surface: bg)),
    home: const LibraryPage(),
  );
}

class Notebook {
  Notebook(this.title, this.color, {this.pages = 1});
  final String title;
  final Color color;
  int pages;
}

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});
  @override
  State<LibraryPage> createState() => _LibraryPageState();
}
class _LibraryPageState extends State<LibraryPage> {
  int selected = 0;
  final books = <Notebook>[
    Notebook('Personal Journal', const Color(0xFF34545A), pages: 12),
    Notebook('Ideas & Concepts', const Color(0xFFB67A58), pages: 8),
    Notebook('Study Notes', const Color(0xFF687D70), pages: 24),
    Notebook('Travel Sketches', const Color(0xFF77738E), pages: 6),
  ];
  void addBook() {
    final c = TextEditingController();
    showDialog<void>(context: context, builder: (ctx) => AlertDialog(
      title: const Text('New notebook'),
      content: TextField(controller: c, autofocus: true, decoration: const InputDecoration(hintText: 'Notebook name')),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
        FilledButton(onPressed: () { if (c.text.trim().isNotEmpty) setState(() => books.insert(0, Notebook(c.text.trim(), const Color(0xFF456C79)))); Navigator.pop(ctx); }, child: const Text('Create')),
      ],
    ));
  }
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 720;
    return Scaffold(
      body: SafeArea(child: Row(children: [
        NavigationRail(
          backgroundColor: dark, extended: wide, selectedIndex: selected,
          onDestinationSelected: (v) => setState(() => selected = v),
          leading: Padding(padding: const EdgeInsets.fromLTRB(12, 22, 12, 34), child: Row(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 38, height: 38, decoration: BoxDecoration(color: teal, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.menu_book_rounded, color: Colors.white)),
            if (wide) const Padding(padding: EdgeInsets.only(left: 10), child: Text('NOTE.', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: 1))),
          ])),
          selectedIconTheme: const IconThemeData(color: teal),
          unselectedIconTheme: const IconThemeData(color: Color(0xFFADB7BA)),
          selectedLabelTextStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          unselectedLabelTextStyle: const TextStyle(color: Color(0xFFADB7BA)),
          destinations: const [
            NavigationRailDestination(icon: Icon(Icons.auto_stories_outlined), selectedIcon: Icon(Icons.auto_stories), label: Text('Library')),
            NavigationRailDestination(icon: Icon(Icons.star_outline_rounded), selectedIcon: Icon(Icons.star_rounded), label: Text('Favorites')),
            NavigationRailDestination(icon: Icon(Icons.photo_library_outlined), selectedIcon: Icon(Icons.photo_library), label: Text('Inspiration')),
            NavigationRailDestination(icon: Icon(Icons.delete_outline_rounded), selectedIcon: Icon(Icons.delete), label: Text('Trash')),
          ],
          trailing: Expanded(child: Align(alignment: Alignment.bottomCenter, child: IconButton(onPressed: () {}, icon: const Icon(Icons.settings_outlined, color: Color(0xFFADB7BA))))),
        ),
        Expanded(child: Column(children: [
          Padding(padding: EdgeInsets.fromLTRB(wide ? 34 : 20, 25, wide ? 34 : 20, 12), child: Row(children: [
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('YOUR CREATIVE SPACE', style: TextStyle(color: muted, fontSize: 10, letterSpacing: 2.1, fontWeight: FontWeight.w800)),
              SizedBox(height: 6), Text('My Library', style: TextStyle(color: ink, fontSize: 30, fontWeight: FontWeight.w900, letterSpacing: -1)),
            ])),
            IconButton(onPressed: () {}, icon: const Icon(Icons.search_rounded, size: 25)),
            const SizedBox(width: 8),
            const CircleAvatar(backgroundColor: Color(0xFFE4E1D9), child: Text('M', style: TextStyle(color: ink, fontWeight: FontWeight.bold))),
          ])),
          Expanded(child: SingleChildScrollView(padding: EdgeInsets.fromLTRB(wide ? 34 : 20, 8, wide ? 34 : 20, 100), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(width: double.infinity, padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: const Color(0xFFE3EBE5), borderRadius: BorderRadius.circular(20)), child: Row(children: [
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Make room for ideas.', style: TextStyle(color: dark, fontSize: 21, fontWeight: FontWeight.w800)),
                SizedBox(height: 6), Text('Write freely. Sketch anything. Keep it all together.', style: TextStyle(color: Color(0xFF64716C), fontSize: 12)),
              ])),
              const Icon(Icons.draw_rounded, color: Color(0xFF78958A), size: 44),
            ])),
            const SizedBox(height: 28),
            Row(children: [const Expanded(child: Text('Notebooks', style: TextStyle(color: ink, fontSize: 19, fontWeight: FontWeight.w800))), Text(books.length.toString() + ' notebooks', style: const TextStyle(color: muted, fontSize: 12))]),
            const SizedBox(height: 15),
            LayoutBuilder(builder: (context, c) {
              final cols = c.maxWidth > 850 ? 4 : c.maxWidth > 520 ? 3 : 2;
              return GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: books.length + 1,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: cols, crossAxisSpacing: 17, mainAxisSpacing: 20, childAspectRatio: .78),
                itemBuilder: (context, i) {
                  if (i == books.length) return InkWell(onTap: addBook, borderRadius: BorderRadius.circular(15), child: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), border: Border.all(color: const Color(0xFFC9C8C0), width: 1.2)), child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_circle_outline, color: muted, size: 34), SizedBox(height: 10), Text('Create notebook', style: TextStyle(color: muted, fontWeight: FontWeight.w600))])));
                  final b = books[i];
                  return InkWell(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EditorPage(notebook: b))), borderRadius: BorderRadius.circular(15), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Expanded(child: Container(width: double.infinity, padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: b.color, borderRadius: BorderRadius.circular(13), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .10), blurRadius: 12, offset: const Offset(0, 5))]), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Icon(Icons.auto_stories_rounded, color: Colors.white70, size: 21), const Spacer(),
                      Text(b.title, maxLines: 2, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800, height: 1.15)),
                      const SizedBox(height: 8), Container(width: 28, height: 2, color: Colors.white60),
                    ]))),
                    const SizedBox(height: 9), Text(b.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: ink, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 3), Text(b.pages.toString() + ' pages · Edited recently', style: const TextStyle(color: muted, fontSize: 10)),
                  ]));
                });
            }),
            const SizedBox(height: 28),
            const Text('Start creating', style: TextStyle(color: ink, fontSize: 19, fontWeight: FontWeight.w800)),
            const SizedBox(height: 13),
            Wrap(spacing: 10, runSpacing: 10, children: [
              _StartChip(icon: Icons.note_add_outlined, label: 'Blank note', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EditorPage(notebook: Notebook('Untitled Note', const Color(0xFF456C79)))))),
              _StartChip(icon: Icons.brush_outlined, label: 'New sketch', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EditorPage(notebook: Notebook('New Sketch', const Color(0xFF456C79)))))),
              _StartChip(icon: Icons.picture_as_pdf_outlined, label: 'PDF markup', onTap: () => _message(context, 'PDF import is planned for a later milestone')),
              _StartChip(icon: Icons.image_outlined, label: 'Add image', onTap: () => _message(context, 'Image import is planned for a later milestone')),
            ]),
          ]))),
        ])),
      ])),
      floatingActionButton: FloatingActionButton.extended(onPressed: addBook, backgroundColor: dark, foregroundColor: Colors.white, icon: const Icon(Icons.add), label: const Text('New notebook')),
    );
  }
}

class _StartChip extends StatelessWidget {
  const _StartChip({required this.icon, required this.label, required this.onTap});
  final IconData icon; final String label; final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => ActionChip(avatar: Icon(icon, size: 18, color: teal), label: Text(label), onPressed: onTap, backgroundColor: Colors.white, side: const BorderSide(color: Color(0xFFE6E4DD)), padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8));
}
void _message(BuildContext context, String s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));

enum PaperStyle { blank, ruled, grid, dotted }
enum Tool { pen, highlighter, eraser }
class InkStroke { InkStroke(this.points, this.color, this.width, this.tool); final List<Offset> points; final Color color; final double width; final Tool tool; }

class EditorPage extends StatefulWidget {
  const EditorPage({super.key, required this.notebook});
  final Notebook notebook;
  @override
  State<EditorPage> createState() => _EditorPageState();
}
class _EditorPageState extends State<EditorPage> {
  final strokes = <InkStroke>[];
  final typedNotes = <HandNote>[];
  final redo = <InkStroke>[];
  Tool tool = Tool.pen;
  PaperStyle paperStyle = PaperStyle.grid;
  Color color = const Color(0xFF202A30);
  double thickness = 3;
  InkStroke? active;
  bool showTools = true;
  String handFont = 'Caveat';
  void begin(Offset p) => setState(() => active = InkStroke([p], color, tool == Tool.highlighter ? thickness * 4 : thickness, tool));
  void append(Offset p) { if (active != null) setState(() => active!.points.add(p)); }
  void end() {
    if (active == null) return;
    setState(() {
      if (tool == Tool.eraser) {
        for (final stroke in List<InkStroke>.from(strokes)) {
          if (stroke.points.any((p) => active!.points.any((e) => (p-e).distance < 18))) strokes.remove(stroke);
        }
      } else { strokes.add(active!); }
      active = null; redo.clear();
    });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFE8E7E2),
    appBar: AppBar(backgroundColor: dark, foregroundColor: Colors.white, title: Text(widget.notebook.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
      leading: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
      actions: [
        IconButton(tooltip: 'Undo', onPressed: strokes.isEmpty ? null : () => setState(() => redo.add(strokes.removeLast())), icon: const Icon(Icons.undo)),
        IconButton(tooltip: 'Redo', onPressed: redo.isEmpty ? null : () => setState(() => strokes.add(redo.removeLast())), icon: const Icon(Icons.redo)),
        IconButton(tooltip: 'Add handwritten text', onPressed: addHandNote, icon: const Icon(Icons.text_fields_rounded)),
        IconButton(tooltip: 'Paper style', onPressed: paperPicker, icon: const Icon(Icons.article_outlined)),
        IconButton(tooltip: 'Tools', onPressed: () => setState(() => showTools = !showTools), icon: const Icon(Icons.tune_rounded)),
      ]),
    body: Column(children: [
      if (showTools) Container(color: const Color(0xFF202A30), padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: [
        toolButton(Tool.pen, Icons.edit_rounded, 'Pen'),
        toolButton(Tool.highlighter, Icons.highlight_rounded, 'Highlight'),
        toolButton(Tool.eraser, Icons.auto_fix_normal_rounded, 'Eraser'),
        const SizedBox(width: 5),
        TextButton.icon(onPressed: addHandNote, icon: const Icon(Icons.text_fields, color: Colors.white), label: const Text('Type → Handwriting', style: TextStyle(color: Colors.white, fontSize: 11))),
        const SizedBox(width: 8), Container(width: 1, height: 30, color: Colors.white24), const SizedBox(width: 8),
        IconButton(tooltip: 'Ink color', onPressed: colorPicker, icon: Icon(Icons.circle, color: color, size: 25)),
        SizedBox(width: 105, child: Slider(value: thickness, min: 1, max: 14, onChanged: (v) => setState(() => thickness = v), activeColor: teal)),
        IconButton(tooltip: 'Clear page', onPressed: () => setState(() { strokes.clear(); redo.clear(); }), icon: const Icon(Icons.delete_outline, color: Colors.white)),
      ]))),
      Expanded(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(12),
            width: 850,
            decoration: BoxDecoration(
              color: const Color(0xFFFFFEFA),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .12), blurRadius: 18, offset: const Offset(0, 6))],
            ),
            child: LayoutBuilder(
              builder: (context, c) => GestureDetector(
                behavior: HitTestBehavior.opaque,
                onPanStart: (d) => begin(d.localPosition),
                onPanUpdate: (d) => append(d.localPosition),
                onPanEnd: (_) => end(),
                child: CustomPaint(
                  size: Size(c.maxWidth, c.maxHeight),
                  painter: PagePainter([...strokes, if (active != null) active!], paperStyle, typedNotes),
                ),
              ),
            ),
          ),
        ),
      ),
      Container(height: 38, color: dark, child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.circle, color: teal, size: 7), SizedBox(width: 8), Text('PAGE 1', style: TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 1.8))])),
    ]),
  );
  Widget toolButton(Tool t, IconData icon, String label) {
    final activeTool = tool == t;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: Tooltip(
        message: label,
        child: InkWell(
          onTap: () => setState(() => tool = t),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
            decoration: BoxDecoration(
              color: activeTool ? teal.withValues(alpha: .22) : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: activeTool ? teal : Colors.transparent),
            ),
            child: Icon(icon, color: activeTool ? teal : Colors.white70, size: 21),
          ),
        ),
      ),
    );
  }
  Future<void> addHandNote() async {
    final controller = TextEditingController();
    String selectedFont = handFont;
    final result = await showDialog<String>(context: context, builder: (ctx) => StatefulBuilder(builder: (ctx, refresh) => AlertDialog(
      title: const Text('Type in handwriting style'),
      content: SizedBox(width: 360, child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: controller, autofocus: true, maxLines: 4, decoration: const InputDecoration(hintText: 'Write your note here...', border: OutlineInputBorder())),
        const SizedBox(height: 14),
        DropdownButtonFormField<String>(value: selectedFont, decoration: const InputDecoration(labelText: 'Handwriting font'), items: const [DropdownMenuItem(value: 'Caveat', child: Text('Caveat – handwritten')), DropdownMenuItem(value: 'Kalam', child: Text('Kalam – neat notes')), DropdownMenuItem(value: 'Patrick Hand', child: Text('Patrick Hand – simple'))], onChanged: (v) { if (v != null) refresh(() => selectedFont = v); }),
        const SizedBox(height: 12),
        Text(controller.text.isEmpty ? 'Your handwriting preview' : controller.text, style: handStyle(selectedFont, 27, color), textAlign: TextAlign.center),
      ])),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')), FilledButton(onPressed: () => Navigator.pop(ctx, selectedFont), child: const Text('Add to page'))],
    )));
    if (result != null && controller.text.trim().isNotEmpty) setState(() { handFont = result; typedNotes.add(HandNote(controller.text.trim(), result, color, const Offset(90, 110), 28)); });
  }
  void colorPicker() {
    const palette = [Color(0xFF202A30), Colors.black, Color(0xFF2458B5), Color(0xFFCE4C4C), Color(0xFF2E8B65), Color(0xFF8B58B5), Color(0xFFE09A32), Color(0xFF16A9B4)];
    showModalBottomSheet<void>(context: context, builder: (ctx) => Padding(padding: const EdgeInsets.all(22), child: Wrap(spacing: 16, runSpacing: 16, children: palette.map((c) => InkWell(onTap: () { setState(() => color = c); Navigator.pop(ctx); }, child: CircleAvatar(backgroundColor: c, radius: 20))).toList())));
  }
  void paperPicker() => showModalBottomSheet<void>(context: context, builder: (ctx) => SafeArea(child: Column(mainAxisSize: MainAxisSize.min, children: PaperStyle.values.map((p) => ListTile(
    leading: Icon(p == PaperStyle.blank ? Icons.crop_square : p == PaperStyle.ruled ? Icons.notes : p == PaperStyle.grid ? Icons.grid_on : Icons.grain),
    title: Text(p.name[0].toUpperCase() + p.name.substring(1)),
    trailing: paperStyle == p ? const Icon(Icons.check, color: teal) : null,
    onTap: () { setState(() => paperStyle = p); Navigator.pop(ctx); },
  )).toList())));
}

class HandNote {
  HandNote(this.text, this.font, this.color, this.position, this.size);
  final String text;
  final String font;
  final Color color;
  final Offset position;
  final double size;
}

TextStyle handStyle(String font, double size, Color color) {
  if (font == 'Kalam') return GoogleFonts.kalam(fontSize: size, color: color, height: 1.25);
  if (font == 'Patrick Hand') return GoogleFonts.patrickHand(fontSize: size, color: color, height: 1.2);
  return GoogleFonts.caveat(fontSize: size, color: color, height: 1.15, fontWeight: FontWeight.w600);
}

class PagePainter extends CustomPainter {
  PagePainter(this.strokes, this.style, this.notes);
  final List<InkStroke> strokes;
  final PaperStyle style;
  final List<HandNote> notes;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = const Color(0xFFE7E5DE)
      ..strokeWidth = .65;
    if (style == PaperStyle.grid) {
      for (double x = 24; x < size.width; x += 24) {
        canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
      }
      for (double y = 24; y < size.height; y += 24) {
        canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
      }
    } else if (style == PaperStyle.ruled) {
      for (double y = 34; y < size.height; y += 30) {
        canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
      }
    } else if (style == PaperStyle.dotted) {
      final dot = Paint()..color = const Color(0xFFD8D6CE);
      for (double x = 18; x < size.width; x += 22) {
        for (double y = 18; y < size.height; y += 22) {
          canvas.drawCircle(Offset(x, y), .8, dot);
        }
      }
    }

    for (final note in notes) {
      final textPainter = TextPainter(
        text: TextSpan(
          text: note.text,
          style: handStyle(note.font, note.size, note.color),
        ),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: (size.width - note.position.dx - 20).clamp(40.0, size.width));
      textPainter.paint(canvas, note.position);
    }

    for (final stroke in strokes) {
      if (stroke.points.isEmpty) continue;
      final paint = Paint()
        ..color = stroke.tool == Tool.highlighter
            ? stroke.color.withValues(alpha: .25)
            : stroke.color
        ..strokeWidth = stroke.width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;
      if (stroke.points.length == 1) {
        canvas.drawCircle(stroke.points.first, stroke.width / 2, paint..style = PaintingStyle.fill);
      } else {
        final path = Path()..moveTo(stroke.points.first.dx, stroke.points.first.dy);
        for (final point in stroke.points.skip(1)) {
          path.lineTo(point.dx, point.dy);
        }
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant PagePainter old) => true;
}
