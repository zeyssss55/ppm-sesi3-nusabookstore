import 'package:material_ui/material_ui.dart';

/// Model data buku untuk katalog NusaBookstore.
class Book {
  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.price,
    required this.category,
    required this.icon,
    required this.accentColor,
    this.imageUrl = '',
  });

  final String id;
  final String title;
  final String author;
  final int price;
  final String category;
  final IconData icon;
  final Color accentColor;
  final String imageUrl;
}

/// Format angka integer ke format mata uang Rupiah (contoh: Rp 85.000).
String formatRupiah(int amount) {
  final String digits = amount.toString();
  final StringBuffer buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    final int remaining = digits.length - i;
    buffer.write(digits[i]);
    if (remaining > 1 && remaining % 3 == 1) {
      buffer.write('.');
    }
  }
  return 'Rp $buffer';
}

/// Daftar buku pilihan dan modul digital kampus NusaBookstore.
const List<Book> sampleBooks = [
  Book(
    id: 'bk-01',
    title: 'Pemrograman Flutter & Dart Modern',
    author: 'Nugraha, M.Kom',
    price: 125000,
    category: 'Mobile Dev',
    icon: Icons.phone_android_rounded,
    accentColor: Color(0xFF0284C7),
  ),
  Book(
    id: 'bk-02',
    title: 'Arsitektur State Management: Provider & BLoC',
    author: 'Yulhan Wahyudin, M.Kom',
    price: 140000,
    category: 'Architecture',
    icon: Icons.account_tree_rounded,
    accentColor: Color(0xFF0D9488),
  ),
  Book(
    id: 'bk-03',
    title: 'Clean Code & Design Patterns di Dart',
    author: 'Raka Pratama, M.T',
    price: 115000,
    category: 'Software Eng',
    icon: Icons.code_rounded,
    accentColor: Color(0xFF7C3AED),
  ),
  Book(
    id: 'bk-04',
    title: 'Desain UI/UX Aplikasi Mobile Interaktif',
    author: 'Siti Rahmawati, M.Ds',
    price: 95000,
    category: 'UI/UX Design',
    icon: Icons.palette_rounded,
    accentColor: Color(0xFFD97706),
  ),
  Book(
    id: 'bk-05',
    title: 'Integrasi REST API & Firebase untuk Flutter',
    author: 'Fajar Hidayat, M.Kom',
    price: 135000,
    category: 'Backend & Cloud',
    icon: Icons.cloud_sync_rounded,
    accentColor: Color(0xFFE11D48),
  ),
];
