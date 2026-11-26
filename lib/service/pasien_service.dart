import 'package:dio/dio.dart';
import '../helpers/api_client.dart';
import '../model/pasien.dart';

class PasienService {
  static const _resource = 'master';
  static const _tipe = 'pasien';

  Map<String, dynamic> _body(Pasien pasien) => {...pasien.toJson(), 'tipe': _tipe};

  Future<List<Pasien>> listData() async {
    final Response response = await ApiClient().get(_resource);
    final List data = response.data as List;
    return data
        .where((json) => json['tipe'] == _tipe)
        .map((json) => Pasien.fromJson(json))
        .toList();
  }

  Future<Pasien> simpan(Pasien pasien) async {
    final Response response = await ApiClient().post(_resource, _body(pasien));
    return Pasien.fromJson(response.data);
  }

  Future<Pasien> ubah(Pasien pasien, String id) async {
    final Response response = await ApiClient().put('$_resource/$id', _body(pasien));
    return Pasien.fromJson(response.data);
  }

  Future<Pasien> getById(String id) async {
    final Response response = await ApiClient().get('$_resource/$id');
    return Pasien.fromJson(response.data);
  }

  Future<Pasien> hapus(Pasien pasien) async {
    final Response response =
        await ApiClient().delete('$_resource/${pasien.id}');
    return Pasien.fromJson(response.data);
  }
}
