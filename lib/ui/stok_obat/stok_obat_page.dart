import 'package:material_ui/material_ui.dart';

import '../../widget/sidebar.dart';
import '../../model/stok_obat.dart';
import '../../service/stok_obat_service.dart';
import 'stok_obat_form.dart';
import 'stok_obat_item.dart';

class StokObatPage extends StatefulWidget {
  const StokObatPage({super.key});

  @override
  State<StokObatPage> createState() => _StokObatPageState();
}

class _StokObatPageState extends State<StokObatPage> {
  late Future<List<StokObat>> _future;

  @override
  void initState() {
    super.initState();
    _future = StokObatService().listData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text("Stok Obat"),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const StokObatForm()),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<StokObat>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          final data = snapshot.data ?? [];
          if (data.isEmpty) {
            return const Center(child: Text('Data Kosong'));
          }
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) => StokObatItem(stok: data[index]),
          );
        },
      ),
    );
  }
}
