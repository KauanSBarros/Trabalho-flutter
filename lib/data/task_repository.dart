import '../models/task.dart';

class TaskRepository {
  // Singleton pattern
  static final TaskRepository _instance = TaskRepository._private();
  factory TaskRepository() => _instance;
  TaskRepository._private();

  final Map<String, List<Task>> _store = {};

  /// Gera uma chave única para a data no formato: 'YYYY-M-D'
  String _keyFromDate(DateTime date) {
    return '${date.year}-${date.month}-${date.day}';
  }

  /// Retorna todas as tarefas para uma data específica
  /// Ordenadas: pendentes primeiro → concluídas depois → alfabético
  List<Task> tasksForDate(DateTime date) {
    final key = _keyFromDate(date);
    final list = _store[key] ?? [];

    // Ordenação inteligente:
    // 1. Pendentes primeiro (isCompleted = false)
    // 2. Concluídas depois (isCompleted = true)
    // 3. Dentro de cada grupo, ordena por título A-Z
    list.sort((a, b) {
      if (a.isCompleted != b.isCompleted) {
        return a.isCompleted ? 1 : -1;
      }
      return a.title.toLowerCase().compareTo(b.title.toLowerCase());
    });

    return List<Task>.from(list);
  }

  /// Adiciona uma nova tarefa para a data especificada
  void addTask(DateTime date, Task task) {
    final key = _keyFromDate(date);
    final list = _store.putIfAbsent(key, () => []);
    list.add(task);
  }

  /// Remove uma tarefa específica da data
  void removeTask(DateTime date, Task task) {
    final key = _keyFromDate(date);
    final list = _store[key];
    if (list != null) {
      list.removeWhere((t) => t.id == task.id);

      // Remove a entrada se a lista ficar vazia
      if (list.isEmpty) {
        _store.remove(key);
      }
    }
  }

  /// Alterna o status de conclusão de uma tarefa
  void toggleTaskDone(DateTime date, Task task) {
    final key = _keyFromDate(date);
    final list = _store[key];
    if (list != null) {
      final index = list.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        list[index] = task.copyWith(isCompleted: !task.isCompleted);
      }
    }
  }

  /// Remove todas as tarefas de uma data específica
  void clearTasksForDate(DateTime date) {
    final key = _keyFromDate(date);
    _store.remove(key);
  }

  /// Retorna todas as datas que possuem tarefas
  List<DateTime> getDatesWithTasks() {
    return _store.keys.map((key) {
      final parts = key.split('-');
      return DateTime(
          int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
    }).toList();
  }

  /// Método útil para debug: retorna estatísticas do repositório
  Map<String, dynamic> getStats() {
    final totalTasks = _store.values.fold(0, (sum, list) => sum + list.length);
    final completedTasks = _store.values.fold(
        0, (sum, list) => sum + list.where((task) => task.isCompleted).length);

    return {
      'totalDates': _store.length,
      'totalTasks': totalTasks,
      'completedTasks': completedTasks,
      'pendingTasks': totalTasks - completedTasks,
    };
  }
}
