import 'package:flutter/material.dart';
import 'services/auth_service.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AuthService auth = AuthService();

  final TextEditingController inputC = TextEditingController();
  double hasil = 0;

  void konversi() {
    setState(() {
      hasil = (double.parse(inputC.text) * 9 / 5) + 32; // Celcius → Fahrenheit
    });
  }

  void logout() async {
    await auth.logout();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Konversi Suhu"),
        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: inputC,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Masukkan Celsius",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: konversi,
              child: const Text("Konversi ke Fahrenheit"),
            ),

            const SizedBox(height: 20),

            Text(
              "Hasil: $hasil °F",
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}