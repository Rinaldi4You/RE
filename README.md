# RedMart - Flutter E-Commerce Single Screen App

Aplikasi mobile E-Commerce modern, minimalis, dan bersih (clean UI) dengan tema **RedMart**. Aplikasi ini dirancang sebagai **Single Screen Application** tanpa navigasi antar halaman, tanpa database/API/login, dan menggunakan data dummy statis yang sepenuhnya interaktif.

---

## 🎨 Tema & Palet Warna
- **Warna Utama**: Merah (`#D32F2F`)
- **Aksen Merah Lembut**: Pink pastel (`#FFEBEE`) untuk badge & active chips
- **Aksen Merah Tua**: Dark crimson (`#B71C1C`) untuk gradasi banner
- **Latar Belakang**: Putih & Abu-abu sangat muda (`#F8F9FA` & `#F5F5F5`)
- **Teks**: Charcoal (`#212121`) & Abu-abu netral (`#757575`)

---

## 📁 Struktur Project (Separation of Concerns)

```text
lib/
│── main.dart                     # Titik masuk aplikasi & konfigurasi tema Material 3
│── screens/
│   └── home_screen.dart          # Halaman utama tunggal (Single Screen) & manajemen state
│── widgets/
│   ├── header_widget.dart        # Logo bulat merah, judul RedMart, notifikasi, & keranjang
│   ├── search_widget.dart        # Search bar interaktif dengan icon & tombol clear
│   ├── banner_widget.dart        # Banner promo merah membulat menggunakan Stack
│   ├── category_widget.dart      # Horizontal ListView kartu kategori produk
│   └── product_card_widget.dart  # Card produk vertikal dengan tombol favorit & keranjang
│── models/
│   ├── category_model.dart       # Model data kategori
│   └── product_model.dart        # Model data produk (dengan status isFavorite)
└── data/
    └── dummy_data.dart           # Data dummy statis kategori dan minimal 6 produk
```

---

## 🧩 Checklist Widget Wajib Flutter

| No | Widget | Penggunaan pada Kode |
|---|---|---|
| 1 | **Scaffold** | Dasar tampilan halaman utama di `HomeScreen` |
| 2 | **SafeArea** | Menjaga konten agar tidak tertutup notch / status bar |
| 3 | **Container** | Pembungkus tata letak, dekorasi kartu, banner, dan badge |
| 4 | **Row** | Tata letak horizontal pada Header, Search, Card, dan Rating |
| 5 | **Column** | Tata letak vertikal teks, detail produk, dan card kategori |
| 6 | **Stack** | Digunakan pada `BannerWidget` (elemen promo & ilustrasi belanja), `HeaderWidget` (badge counter), dan `ProductCardWidget` (badge kategori di atas gambar) |
| 7 | **Expanded** | Membuat tata letak responsif pada `HomeScreen` (body ListView), Search bar, dan detail teks produk |
| 8 | **ListView** | Horizontal ListView pada `CategoryWidget` dan Vertical ListView pada `HomeScreen` untuk produk |
| 9 | **Card** | Digunakan pada kartu kategori dan kartu item produk dengan border radius 16 & shadow halus |
| 10 | **Image** | Menampilkan gambar produk (`Image.network`) dengan loading indicator & graceful error fallback |
| 11 | **Text** | Menampilkan judul, harga, deskripsi, dan rating |
| 12 | **Icon** | Ikon logo, notifikasi, keranjang, kategori, bintang rating, favorit (hati), dan tambah (+) |
| 13 | **TextField** | Input pencarian produk di `SearchWidget` |

---

## ⚡ Fitur Interaktif
1. **Search Bar Live Filtering**: Mengetik pada kolom pencarian langsung memfilter produk berdasarkan nama atau kategori. Dilengkapi tombol hapus (X).
2. **Kategori Filter Interaktif**: Menekan salah satu kartu kategori akan menyaring daftar produk secara real-time. Terdapat tombol reset filter.
3. **Tombol Favorit (Ikon Hati)**: Berubah warna seketika dari abu-abu menjadi merah menyala (`#D32F2F`) dengan animasi halus saat ditekan, serta menampilkan feedback notifikasi singkat (SnackBar).
4. **Tombol Tambah ke Keranjang (+)**: Menambahkan item ke keranjang belanja, memperbarui angka badge pada icon keranjang di Header, serta memunculkan notifikasi konfirmasi (SnackBar).
5. **Efek Ripple (InkWell)**: Setiap Card produk, Card kategori, dan tombol memiliki animasi feedback sentuhan (ripple effect) yang halus sesuai standar Material Design.
6. **Graceful Offline Fallback**: Gambar produk memiliki penanganan error yang rapi, sehingga tetap tampil elegan meskipun perangkat sedang tidak terhubung ke internet.

---

## 🚀 Cara Menjalankan Aplikasi

Pastikan Flutter SDK sudah terpasang di komputer Anda.

1. Buka terminal pada direktori project:
   ```bash
   cd d:\KULIAH\RedMarket
   ```

2. Unduh dependensi (jika diperlukan):
   ```bash
   flutter pub get
   ```

3. Jalankan aplikasi pada perangkat/emulator/browser:
   ```bash
   # Jalankan di Chrome (Web)
   flutter run -d chrome

   # Atau jalankan di emulator Android / device yang terhubung
   flutter run
   ```
