import 'package:material_ui/material_ui.dart';

import '../../model/kunjungan.dart';
import '../../model/pasien.dart';
import '../../model/poli.dart';
import '../../model/pegawai.dart';
import '../../service/kunjungan_service.dart';
import '../../service/pasien_service.dart';
import '../../service/poli_service.dart';
import '../../service/pegawai_service.dart';
import 'kunjungan_page.dart';

class KunjunganUpdateForm extends StatefulWidget {
  final Kunjungan kunjungan;

  const KunjunganUpdateForm({Key? key, required this.kunjungan}) : super(key: key);

  @override
  State<KunjunganUpdateForm> createState() => _KunjunganUpdateFormState();
}

class _KunjunganUpdateFormState extends State<KunjunganUpdateForm> {
  final _formKey = GlobalKey<FormState>();
  final _tanggalKunjunganCtrl = TextEditingController();
  String? _idPasien;
  String? _namaPasien;
  List<Pasien> _listPasien = [];
  String? _idPoli;
  String? _namaPoli;
  List<Poli> _listPoli = [];
  String? _idPegawai;
  String? _namaPegawai;
  List<Pegawai> _listPegawai = [];
  final _keluhanCtrl = TextEditingController();
  static const _opsiStatus = ["Menunggu", "Diperiksa", "Selesai"];
  String? _status;
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _tanggalKunjunganCtrl.text = widget.kunjungan.tanggalKunjungan.length >= 10
        ? widget.kunjungan.tanggalKunjungan.substring(0, 10)
        : widget.kunjungan.tanggalKunjungan;
    _idPasien = widget.kunjungan.idPasien;
    _namaPasien = widget.kunjungan.namaPasien;
    _idPoli = widget.kunjungan.idPoli;
    _namaPoli = widget.kunjungan.namaPoli;
    _idPegawai = widget.kunjungan.idPegawai;
    _namaPegawai = widget.kunjungan.namaPegawai;
    _keluhanCtrl.text = widget.kunjungan.keluhan;
    _status = _opsiStatus.contains(widget.kunjungan.status) ? widget.kunjungan.status : null;
    _muatRelasi();
  }

  @override
  void dispose() {
    _tanggalKunjunganCtrl.dispose();
    _keluhanCtrl.dispose();
    super.dispose();
  }

  Future<void> _muatRelasi() async {
    try {
      final dataPasien = await PasienService().listData();
      final dataPoli = await PoliService().listData();
      final dataPegawai = await PegawaiService().listData();
      if (!mounted) return;
      setState(() {
        _listPasien = _unik(dataPasien, (p) => p.id);
        if (!_listPasien.any((p) => p.id == _idPasien)) {
          _idPasien = null;
          _namaPasien = null;
        }
        _listPoli = _unik(dataPoli, (p) => p.id);
        if (!_listPoli.any((p) => p.id == _idPoli)) {
          _idPoli = null;
          _namaPoli = null;
        }
        _listPegawai = _unik(dataPegawai.where((p) => p.jabatan == 'Dokter').toList(), (p) => p.id);
        if (!_listPegawai.any((p) => p.id == _idPegawai)) {
          _idPegawai = null;
          _namaPegawai = null;
        }
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  List<T> _unik<T>(Iterable<T> data, String? Function(T) idDari) {
    final hasil = <String, T>{};
    for (final p in data) {
      final id = idDari(p);
      if (id != null) hasil[id] = p;
    }
    return hasil.values.toList();
  }

  Future<void> _pilihTanggal(TextEditingController ctrl) async {
    final awal = DateTime.tryParse(ctrl.text) ?? DateTime.now();
    final hasil = await showDatePicker(
      context: context,
      initialDate: awal,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (hasil != null) {
      ctrl.text = "${hasil.year.toString().padLeft(4, '0')}-"
          "${hasil.month.toString().padLeft(2, '0')}-"
          "${hasil.day.toString().padLeft(2, '0')}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Kunjungan")),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _tanggalKunjunganCtrl,
                      readOnly: true,
                      decoration: const InputDecoration(
                        labelText: "Tanggal Kunjungan (pilih tanggal)",
                        suffixIcon: Icon(Icons.calendar_today),
                      ),
                      onTap: () => _pilihTanggal(_tanggalKunjunganCtrl),
                      validator: (v) => (v == null || v.trim().isEmpty) ? "Tanggal Kunjungan wajib diisi" : null,
                    ),
                    DropdownButtonFormField<String>(
                      initialValue:
                          _listPasien.where((p) => p.id == _idPasien).length == 1
                              ? _idPasien
                              : null,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: "Pasien"),
                      items: _listPasien
                          .map((p) => DropdownMenuItem<String>(
                                value: p.id,
                                child: Text("${p.nomorRm} - ${p.nama}"),
                              ))
                          .toList(),
                      onChanged: (v) => setState(() {
                        _idPasien = v;
                        _namaPasien = _listPasien
                            .firstWhere((p) => p.id == v)
                            .nama;
                      }),
                      validator: (v) => v == null ? "Pasien wajib dipilih" : null,
                    ),
                    DropdownButtonFormField<String>(
                      initialValue:
                          _listPoli.where((p) => p.id == _idPoli).length == 1
                              ? _idPoli
                              : null,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: "Poli"),
                      items: _listPoli
                          .map((p) => DropdownMenuItem<String>(
                                value: p.id,
                                child: Text(p.namaPoli),
                              ))
                          .toList(),
                      onChanged: (v) => setState(() {
                        _idPoli = v;
                        _namaPoli = _listPoli
                            .firstWhere((p) => p.id == v)
                            .namaPoli;
                      }),
                      validator: (v) => v == null ? "Poli wajib dipilih" : null,
                    ),
                    DropdownButtonFormField<String>(
                      initialValue:
                          _listPegawai.where((p) => p.id == _idPegawai).length == 1
                              ? _idPegawai
                              : null,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: "Dokter"),
                      items: _listPegawai
                          .map((p) => DropdownMenuItem<String>(
                                value: p.id,
                                child: Text("${p.nama} (${p.jabatan})"),
                              ))
                          .toList(),
                      onChanged: (v) => setState(() {
                        _idPegawai = v;
                        _namaPegawai = _listPegawai
                            .firstWhere((p) => p.id == v)
                            .nama;
                      }),
                      validator: (v) => v == null ? "Dokter wajib dipilih" : null,
                    ),
                    TextFormField(
                      controller: _keluhanCtrl,
                      decoration: const InputDecoration(labelText: "Keluhan"),
                      validator: (v) => (v == null || v.trim().isEmpty) ? "Keluhan wajib diisi" : null,
                    ),
                    DropdownButtonFormField<String>(
                      initialValue: _status,
                      decoration: const InputDecoration(labelText: "Status"),
                      items: _opsiStatus
                          .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) => setState(() => _status = v),
                      validator: (v) => v == null ? "Status wajib dipilih" : null,
                    ),
                    const SizedBox(height: 20),
                    _tombolSimpan(),
                  ],
                ),
              ),
            ),
    );
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final Kunjungan kunjungan = Kunjungan(
        tanggalKunjungan: _tanggalKunjunganCtrl.text.trim(),
        idPasien: _idPasien!,
        namaPasien: _namaPasien ?? '',
        idPoli: _idPoli!,
        namaPoli: _namaPoli ?? '',
        idPegawai: _idPegawai!,
        namaPegawai: _namaPegawai ?? '',
        keluhan: _keluhanCtrl.text.trim(),
        status: _status!,
    );
    try {
      await KunjunganService().ubah(kunjungan, widget.kunjungan.id.toString());
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const KunjunganPage()),
        (route) => route.isFirst,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: _saving ? null : _simpan,
      child: Text(_saving ? "Menyimpan..." : "Simpan Perubahan"),
    );
  }
}
