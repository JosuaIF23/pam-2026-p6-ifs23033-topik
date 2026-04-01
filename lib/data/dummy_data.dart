import 'models/watch_model.dart';

class DummyData {
  DummyData._();

  static List<WatchModel> getWatchesData() {
    return const [
      WatchModel(
        nama: 'Casio MTP',
        gambar: 'assets/images/img_casio_mtp.png',
        deskripsi: 'Jam tangan analog klasik dari Casio dengan desain elegan dan minimalis yang cocok untuk acara formal maupun kasual.',
        fitur: 'Water resistant, strap kulit berkualitas, penunjuk tanggal.',
        kategori: 'Analog Classic',
      ),
      WatchModel(
        nama: 'Huawei Fit 4 Ungu',
        gambar: 'assets/images/img_fit4_ungu.png',
        deskripsi: 'Smartwatch stylish dengan warna ungu cerah, memantau aktivitas dan kesehatan Anda seharian penuh.',
        fitur: 'Sensor detak jantung, pelacakan tidur, baterai tahan 10 hari.',
        kategori: 'Smartwatch',
      ),
      WatchModel(
        nama: 'Huawei Fit 4 Pro Hijau',
        gambar: 'assets/images/img_fit4pro_hijau.png',
        deskripsi: 'Versi Pro dari seri Fit 4 dengan material premium dan fitur olahraga yang lebih lengkap.',
        fitur: 'GPS bawaan, mode olahraga profesional, layar AMOLED.',
        kategori: 'Smartwatch Sport',
      ),
      WatchModel(
        nama: 'G-Shock Dagent',
        gambar: 'assets/images/img_gshock_dagent.png',
        deskripsi: 'Seri G-Shock tangguh yang dirancang untuk bertahan dalam kondisi paling ekstrem sekalipun.',
        fitur: 'Shock resistant, water resistant 200m, timer & stopwatch presisi.',
        kategori: 'Digital Sport',
      ),
      WatchModel(
        nama: 'G-Shock Supra',
        gambar: 'assets/images/img_gshock_supra.png',
        deskripsi: 'Kolaborasi eksklusif G-Shock dengan desain sporty yang terinspirasi dari otomotif.',
        fitur: 'Material resin kuat, auto light switch, alarm multifungsi.',
        kategori: 'Digital Sport',
      ),
      WatchModel(
        nama: 'GT5 Pro Panda',
        gambar: 'assets/images/img_gt5pro_panda.png',
        deskripsi: 'Smartwatch canggih dengan warna hitam putih ala panda, memberikan kesan modern dan futuristik.',
        fitur: 'Panggilan Bluetooth, NFC, pemantauan SpO2.',
        kategori: 'Smartwatch Premium',
      ),
      WatchModel(
        nama: 'GT5 Pro White',
        gambar: 'assets/images/img_gt5pro_white.png',
        deskripsi: 'Jam tangan pintar elegan dengan warna putih bersih, cocok digunakan untuk berbagai momen kebersamaan.',
        fitur: 'Layar tahan gores, wireless charging, tahan air IP68.',
        kategori: 'Smartwatch Premium',
      ),
      WatchModel(
        nama: 'GT6 Pro Honma',
        gambar: 'assets/images/img_gt6pro_honma.png',
        deskripsi: 'Edisi khusus Honma dengan material titanium terbaik untuk daya tahan maksimal dan sangat ringan.',
        fitur: 'Desain golf premium, analisis ayunan, material titanium.',
        kategori: 'Smartwatch Luxury',
      ),
      WatchModel(
        nama: 'Suunto 2 Race',
        gambar: 'assets/images/img_suntoo2_race.png',
        deskripsi: 'Jam tangan yang dirancang khusus untuk para pelari dan atlet ketahanan dengan akurasi rute tinggi.',
        fitur: 'Peta offline, daya tahan baterai ekstrem, metrik pelatihan canggih.',
        kategori: 'Sport Watch',
      ),
      WatchModel(
        nama: 'Valdus Pro Gent',
        gambar: 'assets/images/img_valduspro_gent.png',
        deskripsi: 'Smartwatch dengan gaya formal gentleman, mengkombinasikan teknologi dengan gaya jam tangan klasik.',
        fitur: 'Notifikasi pintar, pemantau kesehatan 24/7, strap besi anti karat.',
        kategori: 'Hybrid Smartwatch',
      ),
    ];
  }
}