import 'package:flutter/material.dart';

void main() {
  runApp(MiAppDeTareas());
}

class MiAppDeTareas extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gerenciador de Tareas',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: PantallaDeTareas(),
    );
  }
}

class PantallaDeTareas extends StatefulWidget {
  @override
  _PantallaDeTareasState createState() => _PantallaDeTareasState();
}

class _PantallaDeTareasState extends State<PantallaDeTareas> {
  final List<String> _tarefas = [];
  

  final TextEditingController _controladorTexto = TextEditingController();

  void _adicionarTarefa() {
    final String novaTarefa = _controladorTexto.text;
    if (novaTarefa.isNotEmpty) {
      setState(() {
        _tarefas.add(novaTarefa);
      });
      _controladorTexto.clear(); 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(' Lista de Tareas'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controladorTexto,
                    decoration: InputDecoration(
                      hintText: 'Escribir nueva tarea...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _adicionarTarefa,
                  child: Text('Adicionar'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _tarefas.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                  child: ListTile(
                    title: Text(_tarefas[index]),
                    trailing: Icon(Icons.check_circle_outline),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
