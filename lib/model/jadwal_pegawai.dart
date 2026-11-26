class JadwalPegawai {
  String? id;
  String idPegawai;
  String namaPegawai;
  String hari;
  String jamMulai;
  String jamSelesai;

  JadwalPegawai({
    this.id,
    required this.idPegawai,
    required this.namaPegawai,
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
  });

  factory JadwalPegawai.fromJson(Map<String, dynamic> json) => JadwalPegawai(
        id: json["id"]?.toString(),
        idPegawai: json["id_pegawai"]?.toString() ?? '',
        namaPegawai: json["nama_pegawai"]?.toString() ?? '',
        hari: json["hari"]?.toString() ?? '',
        jamMulai: json["jam_mulai"]?.toString() ?? '',
        jamSelesai: json["jam_selesai"]?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id_pegawai": idPegawai,
        "nama_pegawai": namaPegawai,
        "hari": hari,
        "jam_mulai": jamMulai,
        "jam_selesai": jamSelesai,
      };
}
