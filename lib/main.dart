import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cadastro de Usuário',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bem-vindo")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Ir para Cadastro"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FormPage()),
            );
          },
        ),
      ),
    );
  }
}

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final TextEditingController _nameController = TextEditingController();
  String _gender = "Masculino";
  bool _acceptTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cadastro")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: "Nome"),
            ),
            const SizedBox(height: 20),

            const Text("Gênero:"),
            Row(
              children: [
                Radio<String>(
                  value: "Masculino",
                  groupValue: _gender,
                  onChanged: (String? value) {
                    setState(() {
                      _gender = value!;
                    });
                  },
                ),
                const Text("Masculino"),
                Radio<String>(
                  value: "Feminino", 
                  groupValue: _gender,
                  onChanged: (String? value) {
                    setState(() {
                      _gender = value!;
                    });
                  },
                ),
                const Text("Feminino"),
              ],
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Checkbox(
                  value: _acceptTerms,
                  onChanged: (bool? value) {
                    setState(() {
                      _acceptTerms = value!;
                    });
                  },
                ),
                const Text("Aceito os termos de uso")
              ],
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text("Enviar"),
              onPressed: () {
                if (_nameController.text.isNotEmpty && _acceptTerms) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SummaryPage(
                        name: _nameController.text,
                        gender: _gender,
                      ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Preencha o nome e aceite os termos!"),
                    ),
                  );
                }
              },
            )
          ],
        ),
      ),
    );
  }
}

class SummaryPage extends StatelessWidget {
  final String name;
  final String gender;

  const SummaryPage({super.key, required this.name, required this.gender});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Resumo")),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Nome: $name"),
                Text("Gênero: $gender"),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Voltar"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}