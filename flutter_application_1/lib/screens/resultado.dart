import 'package:flutter/material.dart';

class ResultadoScreen extends StatelessWidget {
  final String planeta;
  final double combustivel;

  const ResultadoScreen({
    super.key,
    required this.planeta,
    required this.combustivel,
  });

  @override
  Widget build(BuildContext context) {

    Color corCirculo =
        combustivel < 100 ? Colors.green : Colors.red;

    return Scaffold(
      appBar: AppBar(title: const Text("Resultado")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text("Destino: $planeta"),

            const SizedBox(height: 20),

            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: corCirculo,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                combustivel.round().toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              child: const Text("Nova Viagem"),
              onPressed: () {
                Navigator.pop(context, true);
              },
            )
          ],
        ),
      ),
    );
  }
}
