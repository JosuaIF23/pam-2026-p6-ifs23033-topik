import 'package:flutter_test/flutter_test.dart';
import 'package:pam_2026_p6_ifs23033_topik/data/models/watch_model.dart';

void main() {
  group('WatchModel', () {
    const watch = WatchModel(
      nama: 'Casio MTP',
      gambar: 'assets/images/img_casio_mtp.png',
      deskripsi: 'Jam tangan analog klasik.',
      fitur: 'Water resistant.',
      kategori: 'Analog Classic',
    );

    test('membuat objek dengan semua field yang benar', () {
      expect(watch.nama, equals('Casio MTP'));
      expect(watch.gambar, equals('assets/images/img_casio_mtp.png'));
      expect(watch.deskripsi, equals('Jam tangan analog klasik.'));
      expect(watch.fitur, equals('Water resistant.'));
      expect(watch.kategori, equals('Analog Classic'));
    });

    test('copyWith mengubah hanya field yang diberikan', () {
      final updated = watch.copyWith(nama: 'G-Shock');
      expect(updated.nama, equals('G-Shock'));
      // Field lain tetap sama
      expect(updated.gambar, equals(watch.gambar));
      expect(updated.deskripsi, equals(watch.deskripsi));
    });

    test('copyWith tanpa argumen menghasilkan objek yang identik', () {
      final copy = watch.copyWith();
      expect(copy.nama, equals(watch.nama));
      expect(copy.gambar, equals(watch.gambar));
    });

    test('dua objek dengan nama sama dianggap equal', () {
      const other = WatchModel(
        nama: 'Casio MTP',
        gambar: 'assets/images/img_lain.png',
        deskripsi: 'Deskripsi berbeda.',
        fitur: 'Fitur lain.',
        kategori: 'Kategori lain.',
      );
      expect(watch, equals(other));
    });

    test('dua objek dengan nama berbeda tidak equal', () {
      const other = WatchModel(
        nama: 'G-Shock',
        gambar: 'assets/images/img_casio_mtp.png',
        deskripsi: 'Jam tangan analog klasik.',
        fitur: 'Water resistant.',
        kategori: 'Analog Classic',
      );
      expect(watch, isNot(equals(other)));
    });

    test('hashCode konsisten dengan equality', () {
      const same = WatchModel(
        nama: 'Casio MTP',
        gambar: 'assets/images/img_lain.png',
        deskripsi: '-',
        fitur: '-',
        kategori: '-',
      );
      expect(watch.hashCode, equals(same.hashCode));
    });

    test('toString menampilkan nama jam tangan', () {
      expect(watch.toString(), contains('Casio MTP'));
    });
  });
}