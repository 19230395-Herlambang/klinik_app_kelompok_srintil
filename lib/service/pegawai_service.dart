import 'package:dio/dio.dart';
import '../helpers/api_client.dart';
import '../model/pegawai.dart';

class PegawaiService {
  static const _resource = 'master';
  static const _tipe = 'pegawai';

  Map<String, dynamic> _body(Pegawai pegawai) => {...pegawai.toJson(), 'tipe': _tipe};

  Future<List<Pegawai>> listData() async {
    final Response response = await ApiClient().get(_resource);
    final List data = response.data as List;
    return data
        .where((json) => json['tipe'] == _tipe)
        .map((json) => Pegawai.fromJson(json))
        .toList();
  }

  Future<Pegawai> simpan(Pegawai pegawai) async {
    final Response response = await ApiClient().post(_resource, _body(pegawai));
    return Pegawai.fromJson(response.data);
  }

  Future<Pegawai> ubah(Pegawai pegawai, String id) async {
    final Response response = await ApiClient().put('$_resource/$id', _body(pegawai));
    return Pegawai.fromJson(response.data);
  }

  Future<Pegawai> getById(String id) async {
    final Response response = await ApiClient().get('$_resource/$id');
    return Pegawai.fromJson(response.data);
  }

  Future<Pegawai> hapus(Pegawai pegawai) async {
    final Response response =
        await ApiClient().delete('$_resource/${pegawai.id}');
    return Pegawai.fromJson(response.data);
  }
}
