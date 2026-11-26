import 'package:material_ui/material_ui.dart';

import '../../model/stok_obat.dart';
import 'stok_obat_detail.dart';

class StokObatItem extends StatelessWidget {
  final StokObat stok;

  const StokObatItem({super.key, required this.stok});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Card(
        child: ListTile(
          title: Text(stok.namaObat),
          subtitle: Text("Stok: ${stok.jumlah} ${stok.satuan}"),
        ),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => StokObatDetail(stok: stok)),
        );
      },
    );
  }
}
