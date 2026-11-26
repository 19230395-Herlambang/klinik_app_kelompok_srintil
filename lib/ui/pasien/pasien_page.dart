import 'package:material_ui/material_ui.dart';

import '../../widget/sidebar.dart';
import '../../model/pasien.dart';
import '../../service/pasien_service.dart';
import 'pasien_form.dart';
import 'pasien_item.dart';

class PasienPage extends StatefulWidget {
  const PasienPage({super.key});

  @override
  State<PasienPage> createState() => _PasienPageState();
}

class _PasienPageState extends State<PasienPage> {
  late Future<List<Pasien>> _future;

  @override
  void initState() {
    super.initState();
    _future = PasienService().listData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text("Data Pasien"),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PasienForm()),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Pasien>>(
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
            itemBuilder: (context, index) => PasienItem(pasien: data[index]),
          );
        },
      ),
    );
  }
}
