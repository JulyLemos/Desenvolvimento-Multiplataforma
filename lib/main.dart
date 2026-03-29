import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Exercício Montagem GUI',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const CadastroPage(),
    );
  }
}

class CadastroPage extends StatelessWidget {
  const CadastroPage({super.key});

  void _exibirDialogo(BuildContext context, String acao) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Info."),
          content: Text("Opção de $acao"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Ok"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercício Montagem GUI'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tela de cadastro',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            const Text('Nome:', style: TextStyle()),
            const SizedBox(height: 8),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Digite o nome',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            const Text('Endereço:', style: TextStyle()),
            const SizedBox(height: 8),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Digite o endereço',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            const Text('Email:', style: TextStyle()),
            const SizedBox(height: 8),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Digite o email',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            Row(
              children: [
                const Spacer(),
                ElevatedButton(
                  onPressed: () => _exibirDialogo(context, "Cancelar"),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white
                  ),
                  child: const Text('Cancelar'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _exibirDialogo(context, "Salvar"),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white
                  ),
                  child: const Text('Salvar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}