import 'package:material_ui/material_ui.dart';

import '../../model/pegawai.dart';
import '../../service/pegawai_service.dart';
import 'pegawai_page.dart';

class PegawaiUpdateForm extends StatefulWidget {
  final Pegawai pegawai;

  const PegawaiUpdateForm({Key? key, required this.pegawai}) : super(key: key);

  @override
  State<PegawaiUpdateForm> createState() => _PegawaiUpdateFormState();
}

class _PegawaiUpdateFormState extends State<PegawaiUpdateForm> {
  final _formKey = GlobalKey<FormState>();
  final _nipCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  static const _opsiJabatan = ["Dokter", "Perawat", "Bidan", "Apoteker", "Admin"];
  String? _jabatan;
  final _tanggalLahirCtrl = TextEditingController();
  final _nomorTeleponCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _loading = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nipCtrl.text = widget.pegawai.nip;
    _namaCtrl.text = widget.pegawai.nama;
    _jabatan = _opsiJabatan.contains(widget.pegawai.jabatan) ? widget.pegawai.jabatan : null;
    _tanggalLahirCtrl.text = widget.pegawai.tanggalLahir.length >= 10
        ? widget.pegawai.tanggalLahir.substring(0, 10)
        : widget.pegawai.tanggalLahir;
    _nomorTeleponCtrl.text = widget.pegawai.nomorTelepon;
    _emailCtrl.text = widget.pegawai.email;
    _passwordCtrl.text = widget.pegawai.password;
  }

  @override
  void dispose() {
    _nipCtrl.dispose();
    _namaCtrl.dispose();
    _tanggalLahirCtrl.dispose();
    _nomorTeleponCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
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
      appBar: AppBar(title: const Text("Ubah Pegawai")),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nipCtrl,
                      decoration: const InputDecoration(labelText: "NIP"),
                      validator: (v) => (v == null || v.trim().isEmpty) ? "NIP wajib diisi" : null,
                    ),
                    TextFormField(
                      controller: _namaCtrl,
                      decoration: const InputDecoration(labelText: "Nama"),
                      validator: (v) => (v == null || v.trim().isEmpty) ? "Nama wajib diisi" : null,
                    ),
                    DropdownButtonFormField<String>(
                      initialValue: _jabatan,
                      decoration: const InputDecoration(labelText: "Jabatan"),
                      items: _opsiJabatan
                          .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) => setState(() => _jabatan = v),
                      validator: (v) => v == null ? "Jabatan wajib dipilih" : null,
                    ),
                    TextFormField(
                      controller: _tanggalLahirCtrl,
                      readOnly: true,
                      decoration: const InputDecoration(
                        labelText: "Tanggal Lahir (pilih tanggal)",
                        suffixIcon: Icon(Icons.calendar_today),
                      ),
                      onTap: () => _pilihTanggal(_tanggalLahirCtrl),
                      validator: (v) => (v == null || v.trim().isEmpty) ? "Tanggal Lahir wajib diisi" : null,
                    ),
                    TextFormField(
                      controller: _nomorTeleponCtrl,
                      decoration: const InputDecoration(labelText: "Nomor Telepon"),
                      keyboardType: TextInputType.phone,
                      validator: (v) => (v == null || v.trim().isEmpty) ? "Nomor Telepon wajib diisi" : null,
                    ),
                    TextFormField(
                      controller: _emailCtrl,
                      decoration: const InputDecoration(labelText: "Email"),
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) => (v == null || v.trim().isEmpty) ? "Email wajib diisi" : null,
                    ),
                    TextFormField(
                      controller: _passwordCtrl,
                      decoration: const InputDecoration(labelText: "Password"),
                      obscureText: true,
                      validator: (v) => (v == null || v.trim().isEmpty) ? "Password wajib diisi" : null,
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
    final Pegawai pegawai = Pegawai(
        nip: _nipCtrl.text.trim(),
        nama: _namaCtrl.text.trim(),
        jabatan: _jabatan!,
        tanggalLahir: _tanggalLahirCtrl.text.trim(),
        nomorTelepon: _nomorTeleponCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text,
    );
    try {
      await PegawaiService().ubah(pegawai, widget.pegawai.id.toString());
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const PegawaiPage()),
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
