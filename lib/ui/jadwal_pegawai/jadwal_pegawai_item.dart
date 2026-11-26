import 'package:material_ui/material_ui.dart';

import '../../model/jadwal_pegawai.dart';
import 'jadwal_pegawai_detail.dart';

class JadwalPegawaiItem extends StatelessWidget {
  final JadwalPegawai jadwal;

  const JadwalPegawaiItem({super.key, required this.jadwal});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Card(
        child: ListTile(
          title: Text(jadwal.namaPegawai),
          subtitle: Text("${jadwal.hari} • ${jadwal.jamMulai} - ${jadwal.jamSelesai}"),
        ),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => JadwalPegawaiDetail(jadwal: jadwal)),
        );
      },
    );
  }
}
