import 'package:dio/dio.dart';
import '../helpers/api_client.dart';
import '../model/jadwal_pegawai.dart';

class JadwalPegawaiService {
  static const _resource = 'layanan';
  static const _tipe = 'jadwal_pegawai';

  Map<String, dynamic> _body(JadwalPegawai jadwal) => {...jadwal.toJson(), 'tipe': _tipe};

  Future<List<JadwalPegawai>> listData() async {
    final Response response = await ApiClient().get(_resource);
    final List data = response.data as List;
    return data
        .where((json) => json['tipe'] == _tipe)
        .map((json) => JadwalPegawai.fromJson(json))
        .toList();
  }

  Future<JadwalPegawai> simpan(JadwalPegawai jadwal) async {
    final Response response = await ApiClient().post(_resource, _body(jadwal));
    return JadwalPegawai.fromJson(response.data);
  }

  Future<JadwalPegawai> ubah(JadwalPegawai jadwal, String id) async {
    final Response response = await ApiClient().put('$_resource/$id', _body(jadwal));
    return JadwalPegawai.fromJson(response.data);
  }

  Future<JadwalPegawai> getById(String id) async {
    final Response response = await ApiClient().get('$_resource/$id');
    return JadwalPegawai.fromJson(response.data);
  }

  Future<JadwalPegawai> hapus(JadwalPegawai jadwal) async {
    final Response response =
        await ApiClient().delete('$_resource/${jadwal.id}');
    return JadwalPegawai.fromJson(response.data);
  }
}
