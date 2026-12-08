import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import 'package:state_management_demo/main.dart';
import 'package:state_management_demo/providers/cart_provider.dart';

void main() {
  testWidgets('Tambah barang lalu checkout mengosongkan keranjang',
      (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ));

    await tester.tap(find.byIcon(Icons.add).first); // tambah Laptop
    await tester.pumpAndSettle(); // animasi SnackBar muncul
    await tester.pump(const Duration(seconds: 5)); // tunggu SnackBar hilang
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    expect(find.text('Laptop'), findsOneWidget);
    await tester.tap(find.text('Checkout'));
    await tester.pump();
    expect(find.text('Keranjang kosong'), findsOneWidget);
  });

  testWidgets('Format Rupiah, badge jumlah barang, dan hapus per item',
      (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ));

    // Tugas 3: Format Rupiah di katalog
    expect(find.text('Rp 10.000.000'), findsOneWidget);
    expect(find.text('Rp 200.000'), findsOneWidget);
    expect(find.text('Rp 500.000'), findsOneWidget);

    // Tugas 2: Badge tidak terlihat saat keranjang kosong
    Badge badge = tester.widget<Badge>(find.byType(Badge));
    expect(badge.isLabelVisible, isFalse);

    // Tambah 2 barang (Laptop & Mouse)
    await tester.tap(find.byIcon(Icons.add).at(0));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.add).at(1));
    await tester.pump();

    badge = tester.widget<Badge>(find.byType(Badge));
    expect(badge.isLabelVisible, isTrue);
    expect(find.text('2'), findsOneWidget);

    // Buka halaman Keranjang
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    expect(find.text('Rp 10.000.000'), findsOneWidget);
    expect(find.text('Rp 200.000'), findsOneWidget);
    expect(find.text('Total: Rp 10.200.000'), findsOneWidget);

    // Tugas 1: Hapus item pertama (Laptop)
    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pump();

    expect(find.text('Laptop'), findsNothing);
    expect(find.text('Mouse'), findsOneWidget);
    expect(find.text('Total: Rp 200.000'), findsOneWidget);

    // Hapus item terakhir (Mouse)
    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pump();

    expect(find.text('Keranjang kosong'), findsOneWidget);
    expect(find.text('Total: Rp 0'), findsOneWidget);

    // Kembali ke katalog dan pastikan badge tersembunyi lagi
    await tester.pageBack();
    await tester.pumpAndSettle();

    badge = tester.widget<Badge>(find.byType(Badge));
    expect(badge.isLabelVisible, isFalse);
  });
}
