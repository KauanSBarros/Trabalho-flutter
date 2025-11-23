import 'package:flutter/material.dart';
import 'task_list_screen.dart';

class CalendarScreen extends StatefulWidget {
  final String userName;

  const CalendarScreen({Key? key, required this.userName}) : super(key: key);

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _selected = DateTime.now();

  void _selectDay() async {
    final chosen = await showDatePicker(
      context: context,
      initialDate: _selected,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (chosen != null) {
      setState(() {
        _selected = chosen;
      });
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => TaskListScreen(
            date: chosen,
            userName: widget.userName, // PARÂMETRO ADICIONADO
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;
    final formatted =
        "${_selected.day.toString().padLeft(2, '0')}/${_selected.month.toString().padLeft(2, '0')}/${_selected.year}";

    return Scaffold(
      appBar: AppBar(
        title: Text('Bem Vindo, ${widget.userName}!'), // NOME DINÂMICO
        backgroundColor: primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Dia $formatted',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _selectDay,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text('Selecionar o dia'),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TaskListScreen(
                            date: _selected,
                            userName: widget.userName, // PARÂMETRO ADICIONADO
                          ),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary.withOpacity(0.85),
                      ),
                      child: const Text('Ir para tarefas do dia'),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            FloatingActionButton.extended(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TaskListScreen(
                    date: DateTime.now(),
                    userName: widget.userName, // PARÂMETRO ADICIONADO
                  ),
                ),
              ),
              label: const Text('Tarefas do dia'),
              icon: const Icon(Icons.playlist_add_check),
              backgroundColor: primary,
            ),
          ],
        ),
      ),
    );
  }
}
