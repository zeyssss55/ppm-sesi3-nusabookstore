import 'package:material_ui/material_ui.dart';
import 'package:tugas_sesi_3/models/book.dart';

/// Representasi item buku beserta kuantitas di dalam keranjang belanja.
class CartItem {
  CartItem({
    required this.book,
    this.quantity = 1,
  });

  final Book book;
  int quantity;

  int get subtotal => book.price * quantity;
}

/// State Manager terpusat untuk keranjang belanja menggunakan ChangeNotifier.
class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  /// Mengembalikan salinan read-only dari map item keranjang.
  Map<String, CartItem> get items => Map.unmodifiable(_items);

  /// Mengembalikan daftar item keranjang dalam bentuk List.
  List<CartItem> get itemList => _items.values.toList(growable: false);

  /// Mengecek apakah keranjang kosong.
  bool get isEmpty => _items.isEmpty;

  /// Menghitung total seluruh kuantitas buku di keranjang.
  int get totalItems {
    int total = 0;
    for (final CartItem item in _items.values) {
      total += item.quantity;
    }
    return total;
  }

  /// Menghitung total harga seluruh belanjaan secara otomatis.
  int get totalPrice {
    int total = 0;
    for (final CartItem item in _items.values) {
      total += item.subtotal;
    }
    return total;
  }

  /// Menambahkan buku ke keranjang atau menambah kuantitas jika sudah ada.
  void addItem(Book book) {
    if (_items.containsKey(book.id)) {
      _items[book.id]!.quantity += 1;
    } else {
      _items[book.id] = CartItem(book: book, quantity: 1);
    }
    notifyListeners();
  }

  /// Mengurangi kuantitas buku sebanyak 1, atau menghapusnya jika kuantitas = 1.
  void removeItem(String bookId) {
    if (!_items.containsKey(bookId)) return;

    if (_items[bookId]!.quantity > 1) {
      _items[bookId]!.quantity -= 1;
    } else {
      _items.remove(bookId);
    }
    notifyListeners();
  }

  /// Menghapus seluruh isi keranjang belanja.
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
