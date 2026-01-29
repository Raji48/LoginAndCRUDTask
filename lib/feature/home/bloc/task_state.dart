import 'package:equatable/equatable.dart';
import 'package:myapp/feature/home/data/model/task_model.dart';

abstract class TaskState extends Equatable {
  const TaskState();
}

class TaskInitial extends TaskState {
  @override
  List<Object> get props => [];
}

class GetTaskLoadingState extends TaskState {
  @override
  List<Object> get props => [];
}

class GetTaskFailureState extends TaskState {
  const GetTaskFailureState({required this.message});
  final String message;

  @override
  List<Object> get props => [];
}

class GetTaskSuccessState extends TaskState {
  final List<TaskModel> tasks;
  const GetTaskSuccessState(this.tasks);

  @override
  List<Object> get props => [];
}
