import 'package:dio/dio.dart';
import '../helpers/api_client.dart';
import '../model/poli.dart';

class PoliService {
  static const _resource = 'master';
  static const _tipe = 'poli';

  Map<String, dynamic> _body(Poli poli) => {...poli.toJson(), 'tipe': _tipe};

  Future<List<Poli>> listData() async {
    final Response response = await ApiClient().get(_resource);
    final List data = response.data as List;
    return data
        .where((json) => json['tipe'] == _tipe)
        .map((json) => Poli.fromJson(json))
        .toList();
  }

  Future<Poli> simpan(Poli poli) async {
    final Response response = await ApiClient().post(_resource, _body(poli));
    return Poli.fromJson(response.data);
  }

  Future<Poli> ubah(Poli poli, String id) async {
    final Response response = await ApiClient().put('$_resource/$id', _body(poli));
    return Poli.fromJson(response.data);
  }

  Future<Poli> getById(String id) async {
    final Response response = await ApiClient().get('$_resource/$id');
    return Poli.fromJson(response.data);
  }

  Future<Poli> hapus(Poli poli) async {
    final Response response =
        await ApiClient().delete('$_resource/${poli.id}');
    return Poli.fromJson(response.data);
  }
}
