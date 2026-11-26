import 'package:material_ui/material_ui.dart';

import '../../model/jadwal_pegawai.dart';
import '../../model/pegawai.dart';
import '../../service/jadwal_pegawai_service.dart';
import '../../service/pegawai_service.dart';
import 'jadwal_pegawai_page.dart';

class JadwalPegawaiUpdateForm extends StatefulWidget {
  final JadwalPegawai jadwal;

  const JadwalPegawaiUpdateForm({Key? key, required this.jadwal}) : super(key: key);

  @override
  State<JadwalPegawaiUpdateForm> createState() => _JadwalPegawaiUpdateFormState();
}

class _JadwalPegawaiUpdateFormState extends State<JadwalPegawaiUpdateForm> {
  final _formKey = GlobalKey<FormState>();
  String? _idPegawai;
  String? _namaPegawai;
  List<Pegawai> _listPegawai = [];
  static const _opsiHari = ["Senin", "Selasa", "Rabu", "Kamis", "Jumat", "Sabtu", "Minggu"];
  String? _hari;
  final _jamMulaiCtrl = TextEditingController();
  final _jamSelesaiCtrl = TextEditingController();
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _idPegawai = widget.jadwal.idPegawai;
    _namaPegawai = widget.jadwal.namaPegawai;
    _hari = _opsiHari.contains(widget.jadwal.hari) ? widget.jadwal.hari : null;
    _jamMulaiCtrl.text = widget.jadwal.jamMulai;
    _jamSelesaiCtrl.text = widget.jadwal.jamSelesai;
    _muatRelasi();
  }

  @override
  void dispose() {
    _jamMulaiCtrl.dispose();
    _jamSelesaiCtrl.dispose();
    super.dispose();
  }

  Future<void> _muatRelasi() async {
    try {
      final dataPegawai = await PegawaiService().listData();
      if (!mounted) return;
      setState(() {
        _listPegawai = _unik(dataPegawai, (p) => p.id);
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

  Future<void> _pilihJam(TextEditingController ctrl) async {
    TimeOfDay awal = TimeOfDay.now();
    final bagian = ctrl.text.split(':');
    if (bagian.length == 2) {
      final h = int.tryParse(bagian[0]);
      final m = int.tryParse(bagian[1]);
      if (h != null && m != null && h < 24 && m < 60) {
        awal = TimeOfDay(hour: h, minute: m);
      }
    }
    final hasil = await showTimePicker(context: context, initialTime: awal);
    if (hasil != null) {
      ctrl.text = "${hasil.hour.toString().padLeft(2, '0')}:"
          "${hasil.minute.toString().padLeft(2, '0')}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Jadwal Pegawai")),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue:
                          _listPegawai.where((p) => p.id == _idPegawai).length == 1
                              ? _idPegawai
                              : null,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: "Pegawai"),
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
                      validator: (v) => v == null ? "Pegawai wajib dipilih" : null,
                    ),
                    DropdownButtonFormField<String>(
                      initialValue: _hari,
                      decoration: const InputDecoration(labelText: "Hari"),
                      items: _opsiHari
                          .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) => setState(() => _hari = v),
                      validator: (v) => v == null ? "Hari wajib dipilih" : null,
                    ),
                    TextFormField(
                      controller: _jamMulaiCtrl,
                      readOnly: true,
                      decoration: const InputDecoration(
                        labelText: "Jam Mulai (pilih jam)",
                        suffixIcon: Icon(Icons.access_time),
                      ),
                      onTap: () => _pilihJam(_jamMulaiCtrl),
                      validator: (v) => (v == null || v.trim().isEmpty) ? "Jam Mulai wajib diisi" : null,
                    ),
                    TextFormField(
                      controller: _jamSelesaiCtrl,
                      readOnly: true,
                      decoration: const InputDecoration(
                        labelText: "Jam Selesai (pilih jam)",
                        suffixIcon: Icon(Icons.access_time),
                      ),
                      onTap: () => _pilihJam(_jamSelesaiCtrl),
                      validator: (v) => (v == null || v.trim().isEmpty) ? "Jam Selesai wajib diisi" : null,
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
    final JadwalPegawai jadwal = JadwalPegawai(
        idPegawai: _idPegawai!,
        namaPegawai: _namaPegawai ?? '',
        hari: _hari!,
        jamMulai: _jamMulaiCtrl.text.trim(),
        jamSelesai: _jamSelesaiCtrl.text.trim(),
    );
    try {
      await JadwalPegawaiService().ubah(jadwal, widget.jadwal.id.toString());
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const JadwalPegawaiPage()),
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
