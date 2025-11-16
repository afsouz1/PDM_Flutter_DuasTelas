import 'package:flutter/material.dart';
import 'segundaTela.dart'; // importa a nova tela

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  String _name = 'You';
  String _tempName = '';




  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
      return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      body: Center(
        child: Container(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('${_name} have pushed the button this many times:'),
              Text(
                '$_counter',
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              const SizedBox(height: 30),

              TextField(
                decoration: const InputDecoration(
                  labelText: 'Digite seu nome',
                ),
                onChanged: (text) {
                  _tempName = text;
                },
              ),

              const SizedBox(height: 15),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _name = _tempName;
                  });
                },
                child: const Text('Definir Nome'),
              ),

              const SizedBox(height: 15),

              ElevatedButton(
                onPressed: () async {
                  final resultado = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SegundaTela(
                      nome: _name,
                      contador: _counter,
                    )),
                  );

                  if (resultado != null) {
                    setState(() {
                      _counter = resultado;
                    });
                  }
                },
                child: const Text('Ir para segunda tela'),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
