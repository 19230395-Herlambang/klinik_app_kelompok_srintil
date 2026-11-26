import 'package:material_ui/material_ui.dart';
import '../helpers/user_info.dart';
import '../ui/umum/beranda.dart';
import '../ui/umum/login.dart';
import '../ui/poli/poli_page.dart';
import '../ui/pasien/pasien_page.dart';
import '../ui/pegawai/pegawai_page.dart';
import '../ui/kunjungan/kunjungan_page.dart';
import '../ui/jadwal_pegawai/jadwal_pegawai_page.dart';
import '../ui/stok_obat/stok_obat_page.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({Key? key}) : super(key: key);

  void _buka(BuildContext context, Widget halaman) {
    Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => halaman),
        (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
              accountName: Text("Admin"),
              accountEmail: Text("admin@admin.com")),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Beranda"),
            onTap: () => _buka(context, const Beranda()),
          ),
          ListTile(
            leading: const Icon(Icons.accessible),
            title: const Text("Poli"),
            onTap: () => _buka(context, const PoliPage()),
          ),
          ListTile(
            leading: const Icon(Icons.account_box_sharp),
            title: const Text("Pasien"),
            onTap: () => _buka(context, const PasienPage()),
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text("Pegawai"),
            onTap: () => _buka(context, const PegawaiPage()),
          ),
          ListTile(
            leading: const Icon(Icons.event_note),
            title: const Text("Kunjungan"),
            onTap: () => _buka(context, const KunjunganPage()),
          ),
          ListTile(
            leading: const Icon(Icons.calendar_month),
            title: const Text("Jadwal Pegawai"),
            onTap: () => _buka(context, const JadwalPegawaiPage()),
          ),
          ListTile(
            leading: const Icon(Icons.medication),
            title: const Text("Stok Obat"),
            onTap: () => _buka(context, const StokObatPage()),
          ),
          ListTile(
            leading: const Icon(Icons.logout_rounded),
            title: const Text("Keluar"),
            onTap: () async {
              await UserInfo().logout();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const Login()),
                  (route) => false);
            },
          )
        ],
      ),
    );
  }
}
