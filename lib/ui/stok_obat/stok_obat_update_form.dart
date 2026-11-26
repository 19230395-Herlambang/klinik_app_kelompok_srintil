import 'package:material_ui/material_ui.dart';

import '../../model/stok_obat.dart';
import '../../service/stok_obat_service.dart';
import 'stok_obat_page.dart';

class StokObatUpdateForm extends StatefulWidget {
  final StokObat stok;

  const StokObatUpdateForm({Key? key, required this.stok}) : super(key: key);

  @override
  State<StokObatUpdateForm> createState() => _StokObatUpdateFormState();
}

class _StokObatUpdateFormState extends State<StokObatUpdateForm> {
  final _formKey = GlobalKey<FormState>();
  final _namaObatCtrl = TextEditingController();
  final _jumlahCtrl = TextEditingController();
  static const _opsiSatuan = ["Tablet", "Kapsul", "Strip", "Botol", "Tube", "Ampul", "Sachet"];
  String? _satuan;
  bool _loading = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _namaObatCtrl.text = widget.stok.namaObat;
    _jumlahCtrl.text = widget.stok.jumlah.toString();
    _satuan = _opsiSatuan.contains(widget.stok.satuan) ? widget.stok.satuan : null;
  }

  @override
  void dispose() {
    _namaObatCtrl.dispose();
    _jumlahCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Stok Obat")),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _namaObatCtrl,
                      decoration: const InputDecoration(labelText: "Nama Obat"),
                      validator: (v) => (v == null || v.trim().isEmpty) ? "Nama Obat wajib diisi" : null,
                    ),
                    TextFormField(
                      controller: _jumlahCtrl,
                      decoration: const InputDecoration(labelText: "Jumlah"),
                      keyboardType: TextInputType.number,
                      validator: (v) => int.tryParse((v ?? '').trim()) == null ? "Jumlah harus berupa angka" : null,
                    ),
                    DropdownButtonFormField<String>(
                      initialValue: _satuan,
                      decoration: const InputDecoration(labelText: "Satuan"),
                      items: _opsiSatuan
                          .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) => setState(() => _satuan = v),
                      validator: (v) => v == null ? "Satuan wajib dipilih" : null,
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
    final StokObat stok = StokObat(
        namaObat: _namaObatCtrl.text.trim(),
        jumlah: int.parse(_jumlahCtrl.text.trim()),
        satuan: _satuan!,
    );
    try {
      await StokObatService().ubah(stok, widget.stok.id.toString());
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const StokObatPage()),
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
