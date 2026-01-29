import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/feature/home/bloc/task_event.dart';
import 'package:myapp/feature/home/bloc/task_state.dart';
import 'package:myapp/feature/home/data/model/task_model.dart';
import 'package:myapp/feature/home/data/repo/task_repo.dart';

//Task Bloc Logic  and Business login and Emit States
class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository repository;

  TaskBloc(this.repository) : super(TaskInitial()) {
    on<TaskLoadEvent>((event, emit) async {
      emit(GetTaskLoadingState());
      List<TaskModel> tasks = repository.getTasks();
      emit(GetTaskSuccessState(tasks));
    });

    on<AddTaskEvent>((event, emit) {
      repository.addTask(event.task);
      List<TaskModel> tasks = repository.getTasks();
      emit(GetTaskSuccessState(tasks));
    });

    on<UpdateTaskEvent>((event, emit) {
      repository.updateTask(event.task);
      List<TaskModel> tasks = repository.getTasks();
      emit(GetTaskSuccessState(tasks));
      ;
    });

    on<DeleteTaskEvent>((event, emit) {
      repository.deleteTask(event.task);
      List<TaskModel> tasks = repository.getTasks();
      emit(GetTaskSuccessState(tasks));
    });
  }
}
