import 'package:material_ui/material_ui.dart';
import 'helpers/user_info.dart';
import 'ui/umum/beranda.dart';
import 'ui/umum/login.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var token = await UserInfo().getToken();
  runApp(MaterialApp(
    title: "Klinik APP",
    debugShowCheckedModeBanner: false,
    home: token == null ? const Login() : const Beranda(),
  ));
}
