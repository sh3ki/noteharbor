import 'package:flutter_test/flutter_test.dart';
import 'package:noteharbor/main.dart';

void main() {
  testWidgets('NoteHarbor smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const NoteHarborApp());
  });
}
