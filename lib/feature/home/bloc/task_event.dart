import 'package:equatable/equatable.dart';
import 'package:myapp/feature/home/data/model/task_model.dart';

abstract class TaskEvent extends Equatable {
  const TaskEvent();
}

class TaskInitEvent extends TaskEvent {
  const TaskInitEvent();
  @override
  List<Object?> get props => [];
}

class TaskLoadEvent extends TaskEvent {
  const TaskLoadEvent();
  @override
  List<Object?> get props => [];
}

class AddTaskEvent extends TaskEvent {
  final TaskModel task;
  const AddTaskEvent(this.task);
  @override
  List<Object?> get props => [];
}

class UpdateTaskEvent extends TaskEvent {
  final TaskModel task;
  const UpdateTaskEvent(this.task);
  @override
  List<Object?> get props => [];
}

class DeleteTaskEvent extends TaskEvent {
  final TaskModel task;
  const DeleteTaskEvent(this.task);
  @override
  List<Object?> get props => [];
}
