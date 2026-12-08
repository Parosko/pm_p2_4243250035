import 'dart:io';

// minimal belanja buat dapat diskon 10%
const int batasDiskon = 100000;
const double persenDiskon = 0.10;

void main() {
  final Map<String, ({String nama, String kategori, int harga})> katalog = {
    'P01': (nama: 'Kopi Sidikalang 250 g', kategori: 'Kopi', harga: 45000),
    'P02': (nama: 'Kopi Gayo 250 g', kategori: 'Kopi', harga: 55000),
    'P03': (nama: 'Teh Kayu Aro 100 g', kategori: 'Teh', harga: 25000),
    'P04': (nama: 'Gula Aren 500 g', kategori: 'Pemanis', harga: 30000),
    'P05': (nama: 'Bolu Meranti', kategori: 'Makanan', harga: 80000),
  };

  print('KATALOG TOKO OLEH-OLEH MEDAN');
  print('-' * 56);
  print(
    '${'Kode'.padRight(6)}'
    '${'Nama Produk'.padRight(25)}'
    '${'Kategori'.padRight(12)}'
    '${'Harga'.padLeft(13)}',
  );
  print('-' * 56);
  for (final entry in katalog.entries) {
    final produk = entry.value;
    print(
      '${entry.key.padRight(6)}'
      '${produk.nama.padRight(25)}'
      '${produk.kategori.padRight(12)}'
      '${'Rp${produk.harga}'.padLeft(13)}',
    );
  }
  print('-' * 56);

  stdout.write('Pesanan (contoh: P01x2, P03x1): ');
  final String input = (stdin.readLineSync() ?? '').trim();

  final List<({String nama, String kategori, int harga, int jumlah})>
      pesananValid = [];
  final Set<String> kategoriDibeli = <String>{};
  final List<String> itemDitolak = [];

  if (input.isEmpty) {
    itemDitolak.add('(Input pesanan kosong)');
  } else {
    for (final itemMentah in input.split(',')) {
      final String item = itemMentah.trim();
      if (item.isEmpty) continue;

      final List<String> bagian = item.split('x');
      if (bagian.length != 2) {
        itemDitolak.add('$item (format salah)');
        continue;
      }

      // samakan huruf besar biar input p01 tetap kebaca
      final String kode = bagian[0].trim().toUpperCase();
      final String teksJumlah = bagian[1].trim();

      // cek null kalau kode ga ada di map
      final produk = katalog[kode];
      if (produk == null) {
        itemDitolak.add('$item (kode tidak ditemukan)');
        continue;
      }

      // pastikan angka dan lebih dari 0
      final int? jumlah = int.tryParse(teksJumlah);
      if (jumlah == null || jumlah <= 0) {
        itemDitolak.add('$item (jumlah tidak valid)');
        continue;
      }

      pesananValid.add((
        nama: produk.nama,
        kategori: produk.kategori,
        harga: produk.harga,
        jumlah: jumlah,
      ));
      kategoriDibeli.add(produk.kategori);
    }
  }

  final daftarSubtotal = pesananValid
      .map(
        (item) => (
          nama: item.nama,
          jumlah: item.jumlah,
          harga: item.harga,
          subtotal: item.harga * item.jumlah,
        ),
      )
      .toList();

  final int total = daftarSubtotal.fold(0, (acc, item) => acc + item.subtotal);

  var diskon = 0;
  if (total >= batasDiskon) {
    diskon = (total * persenDiskon).round();
  }
  final int jumlahBayar = total - diskon;

  print('\n==================== STRUK BELANJA ====================');
  if (daftarSubtotal.isEmpty) {
    print('Tidak ada pesanan valid.');
  } else {
    print(
      '${'Produk'.padRight(25)}'
      '${'Qty'.padLeft(5)}'
      '${'Harga'.padLeft(12)}'
      '${'Subtotal'.padLeft(13)}',
    );
    print('-' * 55);
    for (final item in daftarSubtotal) {
      print(
        '${item.nama.padRight(25)}'
        '${'${item.jumlah}'.padLeft(5)}'
        '${'Rp${item.harga}'.padLeft(12)}'
        '${'Rp${item.subtotal}'.padLeft(13)}',
      );
    }
  }

  print('-' * 55);
  print('${'Total'.padRight(42)}${'Rp$total'.padLeft(13)}');
  print('${'Diskon (10%)'.padRight(42)}${'Rp$diskon'.padLeft(13)}');
  print('${'Jumlah Bayar'.padRight(42)}${'Rp$jumlahBayar'.padLeft(13)}');
  print('=' * 55);
  print(
    'Kategori dibeli: ${kategoriDibeli.isEmpty ? '-' : kategoriDibeli.join(', ')}',
  );
  print('Item ditolak   : ${itemDitolak.isEmpty ? '-' : itemDitolak.join('; ')}');
}
