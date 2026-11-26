import 'package:material_ui/material_ui.dart';

import '../../model/jadwal_pegawai.dart';
import '../../service/jadwal_pegawai_service.dart';
import 'jadwal_pegawai_page.dart';
import 'jadwal_pegawai_update_form.dart';

class JadwalPegawaiDetail extends StatefulWidget {
  final JadwalPegawai jadwal;

  const JadwalPegawaiDetail({super.key, required this.jadwal});

  @override
  State<JadwalPegawaiDetail> createState() => _JadwalPegawaiDetailState();
}

class _JadwalPegawaiDetailState extends State<JadwalPegawaiDetail> {
  late Future<JadwalPegawai> _future;

  @override
  void initState() {
    super.initState();
    _future = JadwalPegawaiService().getById(widget.jadwal.id.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Jadwal Pegawai")),
      body: FutureBuilder<JadwalPegawai>(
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
                _baris("Pegawai", data.namaPegawai),
                _baris("Hari", data.hari),
                _baris("Jam Mulai", data.jamMulai),
                _baris("Jam Selesai", data.jamSelesai),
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

  Widget _tombolUbah(JadwalPegawai data) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => JadwalPegawaiUpdateForm(jadwal: data),
          ),
        );
      },
      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
      child: const Text("Ubah"),
    );
  }

  Widget _tombolHapus(JadwalPegawai data) {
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
                    await JadwalPegawaiService().hapus(data);
                    if (!mounted) return;
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const JadwalPegawaiPage(),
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
