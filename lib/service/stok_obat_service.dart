import 'package:dio/dio.dart';
import '../helpers/api_client.dart';
import '../model/stok_obat.dart';

class StokObatService {
  static const _resource = 'layanan';
  static const _tipe = 'stok_obat';

  Map<String, dynamic> _body(StokObat stok) => {...stok.toJson(), 'tipe': _tipe};

  Future<List<StokObat>> listData() async {
    final Response response = await ApiClient().get(_resource);
    final List data = response.data as List;
    return data
        .where((json) => json['tipe'] == _tipe)
        .map((json) => StokObat.fromJson(json))
        .toList();
  }

  Future<StokObat> simpan(StokObat stok) async {
    final Response response = await ApiClient().post(_resource, _body(stok));
    return StokObat.fromJson(response.data);
  }

  Future<StokObat> ubah(StokObat stok, String id) async {
    final Response response = await ApiClient().put('$_resource/$id', _body(stok));
    return StokObat.fromJson(response.data);
  }

  Future<StokObat> getById(String id) async {
    final Response response = await ApiClient().get('$_resource/$id');
    return StokObat.fromJson(response.data);
  }

  Future<StokObat> hapus(StokObat stok) async {
    final Response response =
        await ApiClient().delete('$_resource/${stok.id}');
    return StokObat.fromJson(response.data);
  }
}
