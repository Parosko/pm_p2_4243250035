# Aplikasi Console Kasir Sederhana

## A. Identitas Mahasiswa

- **Nama:** Farizky Aulia Lubis
- **NIM:** 4243250035
- **Program Studi:** Ilmu Komputer
- **Mata Kuliah:** Pemrograman Mobile (3KOM40215)

---

## B. Tangkapan Layar Aplikasi

> Simpan file screenshot di folder `screenshots/` sesuai nama file di bawah ini setelah mengambil tangkapan layar terminal.

### 1. Skenario Pesanan Valid (`P01x2, P03x1`)
![Screenshot Pesanan Valid](screenshots/pesanan_valid.png)

### 2. Skenario Pesanan Mengandung Kode Salah (`P01x2, P99x1, P03xabc`)
![Screenshot Pesanan Kode Salah](screenshots/pesanan_kode_salah.png)

---

## C. Penjelasan `var`, `final`, `const`, dan *Null Safety*

Dalam Dart, `var`, `final`, dan `const` dibedakan berdasarkan kapan nilai ditetapkan dan apakah nilainya boleh diubah. `var` dipakai untuk variabel yang nilainya dapat berubah saat program berjalan, misalnya `var diskon = 0;` pada `bin/kasir.dart` baris 98 yang diubah pada baris 100 ketika total belanja mencapai batas diskon. `final` dipakai untuk nilai yang hanya diisi sekali saat *runtime*, seperti `final String input` pada baris 37 dan `final int total` pada baris 96. Sementara itu, `const` dipakai untuk konstanta yang nilainya sudah tetap sejak *compile-time*, contohnya `const int batasDiskon = 100000;` pada baris 4.

Fitur *null safety* mencegah program *crash* akibat nilai `null`. Pada baris 37, `stdin.readLineSync() ?? ''` mengganti nilai `null` menjadi string kosong. Pada baris 62, `katalog[kode]` bertipe *nullable* karena kode bisa tidak ada di `Map`, sehingga dicek dulu dengan `if (produk == null)` pada baris 63. Lalu pada baris 69, `int.tryParse(teksJumlah)` mengembalikan `int?` dan diperiksa pada baris 70 agar input non-angka tidak menghentikan program.

---

## D. Pernyataan Penggunaan AI

Dalam pengerjaan tugas ini, saya menggunakan bantuan asisten AI (Google Antigravity) untuk membantu melengkapi logika kasir di `bin/kasir.dart` serta merapikan dokumentasi di `README.md`. Seluruh alur program, penggunaan `Map`, `List`, `Set`, `Record`, `map`, `fold`, dan *null safety* telah saya periksa dan pahami.

---

## Cara Menjalankan

```bash
dart run bin/kasir.dart
```
