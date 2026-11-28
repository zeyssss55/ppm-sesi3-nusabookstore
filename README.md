# NusaBookstore — Flutter State Management (Provider)

Aplikasi toko buku dan modul digital kampus **NusaBookstore** menggunakan **Flutter** dan **Provider** (`ChangeNotifier`, `MultiProvider`, `Consumer`, `context.watch`, `context.read`) untuk tugas **Pemrograman Perangkat Mobile (PPM) Sesi 3**.

## Identitas Mahasiswa
- **Nama:** Ratu Fawwaz
- **NIM:** 20240040288
- **Program Studi / Kelas:** S1 Teknik Informatika — TI24
- **Universitas:** Universitas Nusa Putra

## Fitur Utama
1. **Katalog Buku (`BookCatalogScreen`)**
   - Menampilkan 5 buku pilihan dalam `ListView` & `Card`.
   - Badge jumlah keranjang pada `AppBar` menggunakan `Consumer<CartProvider>` yang otomatis berubah saat buku ditambahkan.
   - Tombol ganti tema **Light Mode / Dark Mode** pada `AppBar` menggunakan `ThemeProvider` (`context.read<ThemeProvider>().toggleTheme()`).
   - Tombol **Tambah ke Keranjang** menggunakan `context.read<CartProvider>().addItem(book)`.
2. **Keranjang Belanja (`CartScreen`)**
   - Menampilkan daftar buku yang dipilih beserta jumlah masing-masing secara reaktif (`context.watch<CartProvider>()`).
   - Tombol **`-`** (`removeItem`) dan **`+`** (`addItem`) untuk mengatur jumlah buku.
   - Ringkasan **Total Item** dan **Total Pembayaran (Format Rupiah)** yang berubah otomatis.
   - Tombol **Checkout / Bayar** yang menampilkan `SnackBar` konfirmasi dan mengosongkan keranjang (`clearCart()`).
3. **Global Theme Switching (`ThemeProvider`)**
   - Perubahan Light Mode dan Dark Mode langsung berlaku di seluruh layar melalui `MultiProvider` di `lib/main.dart`.

## Struktur Folder
```text
lib/
├── models/
│   └── book.dart
├── providers/
│   ├── cart_provider.dart
│   └── theme_provider.dart
├── screens/
│   ├── catalog_screen.dart
│   └── cart_screen.dart
└── main.dart
```

## Cara Menjalankan
```bash
flutter pub get
flutter run
```
Untuk menjalankan di browser (tanpa Android Emulator):
```bash
flutter run -d chrome
```

## Screenshot Hasil Aplikasi

| Katalog — Light Mode (Badge 0) | Katalog — Dark Mode (Badge Bertambah) |
| :---: | :---: |
| ![Katalog Light Mode](screenshots/01_katalog_light_badge0.png) | ![Katalog Dark Mode & Badge 3](screenshots/02_katalog_dark_badge3.png) |

| Halaman Keranjang & Total Harga | SnackBar Setelah Checkout |
| :---: | :---: |
| ![Halaman Keranjang Belanja](screenshots/03_keranjang_belanja.png) | ![Checkout SnackBar](screenshots/04_checkout_snackbar.png) |
