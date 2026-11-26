import 'package:material_ui/material_ui.dart';

import '../../model/pasien.dart';
import '../../service/pasien_service.dart';
import 'pasien_page.dart';

class PasienForm extends StatefulWidget {
  const PasienForm({Key? key}) : super(key: key);

  @override
  State<PasienForm> createState() => _PasienFormState();
}

class _PasienFormState extends State<PasienForm> {
  final _formKey = GlobalKey<FormState>();
  final _nomorRmCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _tanggalLahirCtrl = TextEditingController();
  final _teleponCtrl = TextEditingController();
  final _alamatCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Pasien")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextField(
                decoration: const InputDecoration(labelText: "Nomor RM"),
                controller: _nomorRmCtrl,
              ),
              TextField(
                decoration: const InputDecoration(labelText: "Nama"),
                controller: _namaCtrl,
              ),
              TextField(
                decoration: const InputDecoration(
                  labelText: "Tanggal Lahir (contoh 2000-05-17)",
                ),
                controller: _tanggalLahirCtrl,
              ),
              TextField(
                decoration: const InputDecoration(labelText: "Nomor Telepon"),
                keyboardType: TextInputType.phone,
                controller: _teleponCtrl,
              ),
              TextField(
                decoration: const InputDecoration(labelText: "Alamat"),
                controller: _alamatCtrl,
              ),
              const SizedBox(height: 20),
              _tombolSimpan(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: () async {
        Pasien pasien = Pasien(
          nomorRm: _nomorRmCtrl.text,
          nama: _namaCtrl.text,
          tanggalLahir: _tanggalLahirCtrl.text,
          nomorTelepon: _teleponCtrl.text,
          alamat: _alamatCtrl.text,
        );
        try {
          await PasienService().simpan(pasien);
          if (!mounted) return;
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const PasienPage()),
            (route) => route.isFirst,
          );
        } catch (e) {
          if (!mounted) return;
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(e.toString())));
        }
      },
      child: const Text("Simpan"),
    );
  }
}
