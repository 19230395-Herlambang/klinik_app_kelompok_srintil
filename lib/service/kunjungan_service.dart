import 'package:dio/dio.dart';
import '../helpers/api_client.dart';
import '../model/kunjungan.dart';

class KunjunganService {
  static const _resource = 'layanan';
  static const _tipe = 'kunjungan';

  Map<String, dynamic> _body(Kunjungan kunjungan) => {...kunjungan.toJson(), 'tipe': _tipe};

  Future<List<Kunjungan>> listData() async {
    final Response response = await ApiClient().get(_resource);
    final List data = response.data as List;
    return data
        .where((json) => json['tipe'] == _tipe)
        .map((json) => Kunjungan.fromJson(json))
        .toList();
  }

  Future<Kunjungan> simpan(Kunjungan kunjungan) async {
    final Response response = await ApiClient().post(_resource, _body(kunjungan));
    return Kunjungan.fromJson(response.data);
  }

  Future<Kunjungan> ubah(Kunjungan kunjungan, String id) async {
    final Response response = await ApiClient().put('$_resource/$id', _body(kunjungan));
    return Kunjungan.fromJson(response.data);
  }

  Future<Kunjungan> getById(String id) async {
    final Response response = await ApiClient().get('$_resource/$id');
    return Kunjungan.fromJson(response.data);
  }

  Future<Kunjungan> hapus(Kunjungan kunjungan) async {
    final Response response =
        await ApiClient().delete('$_resource/${kunjungan.id}');
    return Kunjungan.fromJson(response.data);
  }
}
