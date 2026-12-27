import 'package:flutter_test/flutter_test.dart';
import 'package:note_sketchbook/main.dart';

void main() {
  testWidgets('home screen shows Note & Sketchbook', (tester) async {
    await tester.pumpWidget(const NoteSketchbookApp());
    expect(find.text('NOTE & SKETCHBOOK'), findsOneWidget);
    expect(find.text('My notebooks'), findsOneWidget);
  });
}
