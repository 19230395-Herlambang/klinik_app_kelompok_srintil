class StokObat {
  String? id;
  String namaObat;
  int jumlah;
  String satuan;

  StokObat({
    this.id,
    required this.namaObat,
    required this.jumlah,
    required this.satuan,
  });

  factory StokObat.fromJson(Map<String, dynamic> json) => StokObat(
        id: json["id"]?.toString(),
        namaObat: json["nama_obat"]?.toString() ?? '',
        jumlah: int.tryParse(json["jumlah"].toString()) ?? 0,
        satuan: json["satuan"]?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
        "nama_obat": namaObat,
        "jumlah": jumlah,
        "satuan": satuan,
      };
}
