import 'package:flutter/material.dart';

class SegundaTela extends StatelessWidget {
  final String nome;
  final int contador;


  const SegundaTela({
    super.key,
    required this.nome,
    required this.contador,
  });


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Segunda Tela'),

      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Nome recebido: $nome',
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 10),

            Text(
              'Contador recebido: $contador',
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, contador + 1);
              },
              child: const Text('Voltar'),
            ),
          ],
        ),
      ),
    );
  }
}
