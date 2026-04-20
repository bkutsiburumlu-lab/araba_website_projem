// bu uygulamanın çalışıp çalışmadığına dair oluşturduğum temel widget testi.
// Test sırasında butonlara tıklamak veya ekranı kaydırmak için bu aracı kullanıyorum.
// Ekrandaki yazıları okumak ve özelliklerin (renk, boyut, içerik) doğruluğunu kontrol etmek için kullandım.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:arabawebsite/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
// Uygulamayı test için başlatır ve ilk ekran görüntüsünü oluşturur.
    await tester.pumpWidget(const MyApp());

    // Uygulama ilk açıldığında sayacı 0 dan başlatır
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Ekrandaki artı ikonuna tıklar
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Sayacın artttığını kontrol eder
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
