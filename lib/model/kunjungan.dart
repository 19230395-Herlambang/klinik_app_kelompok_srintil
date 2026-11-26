class Kunjungan {
  String? id;
  String tanggalKunjungan;
  String idPasien;
  String namaPasien;
  String idPoli;
  String namaPoli;
  String idPegawai;
  String namaPegawai;
  String keluhan;
  String status;

  Kunjungan({
    this.id,
    required this.tanggalKunjungan,
    required this.idPasien,
    required this.namaPasien,
    required this.idPoli,
    required this.namaPoli,
    required this.idPegawai,
    required this.namaPegawai,
    required this.keluhan,
    required this.status,
  });

  factory Kunjungan.fromJson(Map<String, dynamic> json) => Kunjungan(
        id: json["id"]?.toString(),
        tanggalKunjungan: json["tanggal_kunjungan"]?.toString() ?? '',
        idPasien: json["id_pasien"]?.toString() ?? '',
        namaPasien: json["nama_pasien"]?.toString() ?? '',
        idPoli: json["id_poli"]?.toString() ?? '',
        namaPoli: json["nama_poli"]?.toString() ?? '',
        idPegawai: json["id_pegawai"]?.toString() ?? '',
        namaPegawai: json["nama_pegawai"]?.toString() ?? '',
        keluhan: json["keluhan"]?.toString() ?? '',
        status: json["status"]?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
        "tanggal_kunjungan": tanggalKunjungan,
        "id_pasien": idPasien,
        "nama_pasien": namaPasien,
        "id_poli": idPoli,
        "nama_poli": namaPoli,
        "id_pegawai": idPegawai,
        "nama_pegawai": namaPegawai,
        "keluhan": keluhan,
        "status": status,
      };
}
