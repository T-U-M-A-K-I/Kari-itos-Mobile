import 'package:flutter_test/flutter_test.dart';
import 'package:karinito_store/main.dart';

void main() {
  testWidgets('Verificar pantalla inicial de KARIÑITO STORE', (WidgetTester tester) async {
    await tester.pumpWidget(const KarinitoStoreApp());

    expect(find.text('KARIÑITO STORE'), findsOneWidget);
    expect(find.text('Administración de tienda'), findsOneWidget);
    expect(find.text('Comenzar'), findsOneWidget);

    await tester.tap(find.text('Comenzar'));
    await tester.pumpAndSettle();

    expect(find.text('Flutter funciona correctamente'), findsOneWidget);
  });
}