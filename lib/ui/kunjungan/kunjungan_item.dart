import 'package:material_ui/material_ui.dart';

import '../../model/kunjungan.dart';
import 'kunjungan_detail.dart';

class KunjunganItem extends StatelessWidget {
  final Kunjungan kunjungan;

  const KunjunganItem({super.key, required this.kunjungan});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Card(
        child: ListTile(
          title: Text(kunjungan.namaPasien),
          subtitle: Text("${kunjungan.namaPoli} • ${kunjungan.tanggalKunjungan}\nDokter: ${kunjungan.namaPegawai} • ${kunjungan.status}"),
          isThreeLine: true,
        ),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => KunjunganDetail(kunjungan: kunjungan)),
        );
      },
    );
  }
}
