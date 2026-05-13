import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
// Jika Anda tidak menjalankan 'flutterfire configure' via CLI, 
// baris 'firebase_options.dart' ini bisa dihapus atau dikomentari.
// import 'firebase_options.dart'; 
import 'login_page.dart';

void main() async {
  // Wajib ada agar plugin native (Firebase) bisa berjalan
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Firebase berdasarkan file google-services.json yang kita pasang tadi
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Konversi Suhu App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Mengarahkan ke halaman login sesuai instruksi di PDF
      home: const LoginPage(),
    );
  }
}