import 'package:material_ui/material_ui.dart';

import '../../widget/sidebar.dart';
import '../../model/jadwal_pegawai.dart';
import '../../service/jadwal_pegawai_service.dart';
import 'jadwal_pegawai_form.dart';
import 'jadwal_pegawai_item.dart';

class JadwalPegawaiPage extends StatefulWidget {
  const JadwalPegawaiPage({super.key});

  @override
  State<JadwalPegawaiPage> createState() => _JadwalPegawaiPageState();
}

class _JadwalPegawaiPageState extends State<JadwalPegawaiPage> {
  late Future<List<JadwalPegawai>> _future;

  @override
  void initState() {
    super.initState();
    _future = JadwalPegawaiService().listData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text("Jadwal Pegawai"),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const JadwalPegawaiForm()),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<JadwalPegawai>>(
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
            itemBuilder: (context, index) => JadwalPegawaiItem(jadwal: data[index]),
          );
        },
      ),
    );
  }
}
