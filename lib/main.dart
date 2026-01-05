import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'data/fake_database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔥 Charger les utilisateurs AVANT de lancer l'app
  await loadUsers();

  runApp(const KachlyApp());
}

class KachlyApp extends StatelessWidget {
  const KachlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kachly Wallet',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: const LoginScreen(),
    );
  }
}
