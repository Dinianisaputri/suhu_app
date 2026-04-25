import 'package:flutter/material.dart';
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
    );
  }
}