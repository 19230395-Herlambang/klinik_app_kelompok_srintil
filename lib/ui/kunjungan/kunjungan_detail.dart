import 'package:material_ui/material_ui.dart';

import '../../model/kunjungan.dart';
import '../../service/kunjungan_service.dart';
import 'kunjungan_page.dart';
import 'kunjungan_update_form.dart';

class KunjunganDetail extends StatefulWidget {
  final Kunjungan kunjungan;

  const KunjunganDetail({super.key, required this.kunjungan});

  @override
  State<KunjunganDetail> createState() => _KunjunganDetailState();
}

class _KunjunganDetailState extends State<KunjunganDetail> {
  late Future<Kunjungan> _future;

  @override
  void initState() {
    super.initState();
    _future = KunjunganService().getById(widget.kunjungan.id.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Kunjungan")),
      body: FutureBuilder<Kunjungan>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          if (!snapshot.hasData) {
            return const Center(child: Text('Data Tidak Ditemukan'));
          }
          final data = snapshot.data!;
          return SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                _baris("Tanggal Kunjungan", data.tanggalKunjungan),
                _baris("Pasien", data.namaPasien),
                _baris("Poli", data.namaPoli),
                _baris("Dokter", data.namaPegawai),
                _baris("Keluhan", data.keluhan),
                _baris("Status", data.status),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [_tombolUbah(data), _tombolHapus(data)],
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _baris(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text("$label : $nilai", style: const TextStyle(fontSize: 18)),
      ),
    );
  }

  Widget _tombolUbah(Kunjungan data) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => KunjunganUpdateForm(kunjungan: data),
          ),
        );
      },
      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
      child: const Text("Ubah"),
    );
  }

  Widget _tombolHapus(Kunjungan data) {
    return ElevatedButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (dialogContext) => AlertDialog(
            content: const Text("Yakin ingin menghapus data ini?"),
            actions: [
              ElevatedButton(
                onPressed: () async {
                  Navigator.pop(dialogContext);
                  try {
                    await KunjunganService().hapus(data);
                    if (!mounted) return;
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const KunjunganPage(),
                      ),
                      (route) => route.isFirst,
                    );
                  } catch (e) {
                    if (!mounted) return;
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: const Text("YA"),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(dialogContext),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: const Text("Tidak"),
              ),
            ],
          ),
        );
      },
      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
      child: const Text("Hapus"),
    );
  }
}
