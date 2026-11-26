import 'package:material_ui/material_ui.dart';

import '../../widget/sidebar.dart';
import '../../model/kunjungan.dart';
import '../../service/kunjungan_service.dart';
import 'kunjungan_form.dart';
import 'kunjungan_item.dart';

class KunjunganPage extends StatefulWidget {
  const KunjunganPage({super.key});

  @override
  State<KunjunganPage> createState() => _KunjunganPageState();
}

class _KunjunganPageState extends State<KunjunganPage> {
  late Future<List<Kunjungan>> _future;

  @override
  void initState() {
    super.initState();
    _future = KunjunganService().listData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text("Kunjungan"),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const KunjunganForm()),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Kunjungan>>(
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
            itemBuilder: (context, index) => KunjunganItem(kunjungan: data[index]),
          );
        },
      ),
    );
  }
}
