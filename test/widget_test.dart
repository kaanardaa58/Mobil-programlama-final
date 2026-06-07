import 'dart:io'; // İnternet izinlerini yönetmek için eklendi
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mobil_final/main.dart'; 

void main() {
  // Testler başlamadan önce çalışır ve test ortamında gerçek internet isteklerine izin verir.
  setUpAll(() {
    HttpOverrides.global = null;
  });

  testWidgets('Telegram Klonu temel arayüz testi', (WidgetTester tester) async {
    // Uygulamamızı inşa et ve tetikle.
    await tester.pumpWidget(const TelegramCloneApp());

    // AppBar'da 'Telegram' başlığının bulunduğunu doğrula.
    expect(find.text('Telegram'), findsWidgets);

    // Ekranda arama (search) ve düzenleme (edit) ikonlarının bulunduğunu doğrula.
    expect(find.byIcon(Icons.search), findsOneWidget);
    expect(find.byIcon(Icons.edit), findsOneWidget);
    
    // Sayaç uygulamasındaki '0' veya '1' metinlerinin artık OLMADIĞINI doğrula.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsNothing);
  });
}