import 'package:material_ui/material_ui.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'Service/api42.dart';
import 'app.dart';

Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');

  final api = Api42(
    uid: dotenv.env['API42_UID']!,
    secret: dotenv.env['API42_SECRET']!,
  );

  runApp(ArgusApp(api: api));
}
