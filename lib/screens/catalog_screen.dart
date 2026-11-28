import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tugas_sesi_3/models/book.dart';
import 'package:tugas_sesi_3/providers/cart_provider.dart';
import 'package:tugas_sesi_3/providers/theme_provider.dart';
import 'package:tugas_sesi_3/screens/cart_screen.dart';

/// Halaman utama katalog buku NusaBookstore.
class BookCatalogScreen extends StatelessWidget {
  const BookCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'NusaBookstore',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.2,
              ),
            ),
            Text(
              'Katalog Buku & Modul Digital Kampus',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          // Tombol Toggle Light / Dark Mode menggunakan ThemeProvider
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) {
              return IconButton(
                key: const Key('toggle_theme_button'),
                tooltip: themeProvider.isDarkMode
                    ? 'Beralih ke Light Mode'
                    : 'Beralih ke Dark Mode',
                onPressed: () {
                  context.read<ThemeProvider>().toggleTheme();
                },
                icon: Icon(
                  themeProvider.isDarkMode
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                ),
              );
            },
          ),

          // Ikon Keranjang dengan Badge dinamis menggunakan Consumer<CartProvider>
          Consumer<CartProvider>(
            builder: (context, cart, _) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: IconButton(
                  key: const Key('open_cart_button'),
                  tooltip: 'Buka Keranjang Belanja',
                  onPressed: () {
                    ScaffoldMessenger.of(context).clearSnackBars();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const CartScreen(),
                      ),
                    );
                  },
                  icon: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Icon(Icons.shopping_cart_rounded, size: 26),
                      Positioned(
                        right: -6,
                        top: -6,
                        child: Container(
                          key: const Key('cart_badge_container'),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5.5,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: cart.totalItems > 0
                                ? const Color(0xFFE11D48)
                                : colorScheme.secondary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          constraints: const BoxConstraints(minWidth: 19),
                          child: Text(
                            '${cart.totalItems}',
                            key: const Key('cart_badge_text'),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFF8FAFC),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        itemCount: sampleBooks.length,
        separatorBuilder: (_, _) => const SizedBox(height: 14),
        itemBuilder: (context, index) {
          final Book book = sampleBooks[index];
          return _BookCard(book: book);
        },
      ),
    );
  }
}

class _BookCard extends StatelessWidget {
  const _BookCard({required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover Placeholder Buku
            Container(
              width: 82,
              height: 108,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(
                  colors: [
                    book.accentColor,
                    book.accentColor.withValues(alpha: 0.72),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Icon(
                book.icon,
                size: 40,
                color: const Color(0xFFF8FAFC),
              ),
            ),
            const SizedBox(width: 14),

            // Informasi Buku & Tombol Tambah ke Keranjang
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: book.accentColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      book.category,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: book.accentColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    book.title,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    book.author,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        formatRupiah(book.price),
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      key: Key('add_book_${book.id}'),
                      onPressed: () {
                        context.read<CartProvider>().addItem(book);
                        ScaffoldMessenger.of(context).clearSnackBars();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '"${book.title}" ditambahkan ke keranjang.',
                            ),
                            behavior: SnackBarBehavior.floating,
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.add_shopping_cart_rounded,
                        size: 18,
                      ),
                      label: const Text(
                        'Tambah ke Keranjang',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
