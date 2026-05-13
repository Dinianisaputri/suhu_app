import 'package:flutter/material.dart';
<<<<<<< HEAD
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
=======
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/suhu_bloc.dart';
import 'bloc/suhu_event.dart';
import 'bloc/suhu_state.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => SuhuBloc(),
        child: HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Konversi Suhu (Bloc)")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukkan Celcius",
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                if (controller.text.isEmpty) return;

                context.read<SuhuBloc>().add(
                  ConvertSuhu(double.parse(controller.text)),
                );
              },
              child: Text("Convert"),
            ),

            SizedBox(height: 20),

            BlocBuilder<SuhuBloc, SuhuState>(
              builder: (context, state) {
                if (state is SuhuResult) {
                  return Text(
                    "Hasil: ${state.hasil}",
                    style: TextStyle(fontSize: 20),
                  );
                }
                return Text("Belum ada hasil");
              },
            ),
          ],
        ),
      ),
>>>>>>> e400bc118aba4af3794c854bf4b7afdf94eff769
    );
  }
}