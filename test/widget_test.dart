import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tugas_sesi_3/main.dart';
import 'package:tugas_sesi_3/providers/cart_provider.dart';
import 'package:tugas_sesi_3/providers/theme_provider.dart';

void main() {
  Widget createTestApp() {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const NusaBookstoreApp(),
    );
  }

  testWidgets(
      'NusaBookstore: tambah item, badge reaktif, toggle tema, ubah kuantitas, dan checkout',
      (WidgetTester tester) async {
    await tester.pumpWidget(createTestApp());

    // 1. Cek katalog & badge awal = 0
    expect(find.text('NusaBookstore'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const Key('cart_badge_text'))).data,
      '0',
    );

    // 2. Uji toggle tema Light -> Dark -> Light
    MaterialApp appBefore = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(appBefore.themeMode, ThemeMode.light);

    await tester.tap(find.byKey(const Key('toggle_theme_button')));
    await tester.pumpAndSettle();

    MaterialApp appDark = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(appDark.themeMode, ThemeMode.dark);

    await tester.tap(find.byKey(const Key('toggle_theme_button')));
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.light,
    );

    // 3. Tambah buku ke keranjang & cek badge langsung berubah
    await tester.tap(find.byKey(const Key('add_book_bk-01')));
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const Key('cart_badge_text'))).data,
      '1',
    );

    await tester.tap(find.byKey(const Key('add_book_bk-01')));
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const Key('cart_badge_text'))).data,
      '2',
    );

    // 4. Buka halaman Keranjang Belanja
    await tester.tap(find.byKey(const Key('open_cart_button')));
    await tester.pumpAndSettle();

    expect(find.text('Keranjang Belanja'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const Key('cart_qty_bk-01'))).data,
      '2',
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('cart_total_price_text'))).data,
      'Rp 250.000',
    );

    // 5. Uji tombol + dan - di halaman keranjang
    await tester.tap(find.byKey(const Key('cart_inc_bk-01')));
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const Key('cart_qty_bk-01'))).data,
      '3',
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('cart_total_price_text'))).data,
      'Rp 375.000',
    );

    await tester.tap(find.byKey(const Key('cart_dec_bk-01')));
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const Key('cart_qty_bk-01'))).data,
      '2',
    );

    // 6. Uji tombol Checkout / Bayar -> SnackBar muncul & keranjang kosong
    await tester.tap(find.byKey(const Key('checkout_button')));
    await tester.pumpAndSettle();

    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Keranjang belanja masih kosong'), findsOneWidget);
  });
}
