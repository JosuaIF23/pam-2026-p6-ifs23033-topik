import 'package:flutter_test/flutter_test.dart';
import 'package:pam_2026_p6_ifs23033_topik/data/dummy_data.dart';
import 'package:pam_2026_p6_ifs23033_topik/data/models/watch_model.dart';

void main() {
  group('DummyData.getWatchesData()', () {
    late List<WatchModel> watches;

    setUp(() {
      watches = DummyData.getWatchesData();
    });

    test('mengembalikan list yang tidak kosong', () {
      expect(watches, isNotEmpty);
    });

    test('mengembalikan minimal 10 jam tangan', () {
      expect(watches.length, greaterThanOrEqualTo(10));
    });

    test('semua jam tangan memiliki nama yang tidak kosong', () {
      for (final watch in watches) {
        expect(watch.nama, isNotEmpty,
            reason: 'Nama tidak boleh kosong untuk: ${watch.nama}');
      }
    });

    test('semua jam tangan memiliki path gambar yang valid', () {
      for (final watch in watches) {
        expect(watch.gambar, startsWith('assets/images/'),
            reason: 'Path gambar tidak valid untuk: ${watch.nama}');
        expect(watch.gambar, endsWith('.png'),
            reason: 'Gambar harus berformat .png untuk: ${watch.nama}');
      }
    });

    test('semua jam tangan memiliki deskripsi yang tidak kosong', () {
      for (final watch in watches) {
        expect(watch.deskripsi, isNotEmpty,
            reason: 'Deskripsi kosong untuk: ${watch.nama}');
      }
    });

    test('tidak ada nama jam tangan yang duplikat', () {
      final namaList = watches.map((w) => w.nama).toList();
      final namaSet = namaList.toSet();
      expect(namaSet.length, equals(namaList.length),
          reason: 'Ditemukan nama jam tangan yang duplikat');
    });

    test('data "Casio MTP" terdapat dalam list', () {
      final casio = watches.where((w) => w.nama == 'Casio MTP').firstOrNull;
      expect(casio, isNotNull);
      expect(casio!.gambar, contains('casio'));
    });

    test('filter pencarian berdasarkan nama bekerja dengan benar', () {
      final hasil = watches
          .where((w) => w.nama.toLowerCase().contains('g-shock'))
          .toList();
      expect(hasil.length, equals(2)); // G-Shock Dagent & G-Shock Supra
    });

    test('memanggil getWatchesData dua kali menghasilkan data yang sama', () {
      final watches2 = DummyData.getWatchesData();
      expect(watches.length, equals(watches2.length));
      for (int i = 0; i < watches.length; i++) {
        expect(watches[i].nama, equals(watches2[i].nama));
      }
    });
  });
}