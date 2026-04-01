class WatchModel {
  const WatchModel({
    required this.nama,
    required this.gambar,
    required this.deskripsi,
    required this.fitur,
    required this.kategori,
  });

  final String nama;
  final String gambar;
  final String deskripsi;
  final String fitur;
  final String kategori; // Menggantikan efekSamping

  WatchModel copyWith({
    String? nama,
    String? gambar,
    String? deskripsi,
    String? fitur,
    String? kategori,
  }) {
    return WatchModel(
      nama: nama ?? this.nama,
      gambar: gambar ?? this.gambar,
      deskripsi: deskripsi ?? this.deskripsi,
      fitur: fitur ?? this.fitur,
      kategori: kategori ?? this.kategori,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is WatchModel && runtimeType == other.runtimeType && nama == other.nama;

  @override
  int get hashCode => nama.hashCode;

  @override
  String toString() => 'WatchModel(nama: $nama)';
}