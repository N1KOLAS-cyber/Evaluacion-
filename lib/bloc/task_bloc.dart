import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import 'task_event.dart';
import 'task_state.dart';
import '../models/task.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(const TaskState()) {
    on<AddTaskEvent>(_onAddTask);
    on<DeleteTaskEvent>(_onDeleteTask);
  }

  void _onAddTask(AddTaskEvent event, Emitter<TaskState> emit) {
    if (event.taskText.trim().isNotEmpty) {
      final newTask = Task(
        id: const Uuid().v4(),
        text: event.taskText.trim(),
        createdAt: DateTime.now(),
      );

      final updatedTasks = List<Task>.from(state.tasks)..add(newTask);
      emit(state.copyWith(tasks: updatedTasks));
    }
  }

  void _onDeleteTask(DeleteTaskEvent event, Emitter<TaskState> emit) {
    final updatedTasks = state.tasks.where((task) => task.id != event.taskId).toList();
    emit(state.copyWith(tasks: updatedTasks));
  }
}
