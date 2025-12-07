import 'package:flutter_test/flutter_test.dart';

import 'package:video_module_example/view/pages/main_page.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MainPage());
  });
}
