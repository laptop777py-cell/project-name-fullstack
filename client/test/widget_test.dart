import 'package:flutter_test/flutter_test.dart';
import 'package:project_name/main.dart';

void main() {
  testWidgets('dashboard renders', (tester) async {
    await tester.pumpWidget(const ProjectApp());
    expect(find.text('Make today count.'), findsOneWidget);
    expect(find.text('Your daily habits'), findsOneWidget);
  });
}
