import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:myapp/feature/home/bloc/task_bloc.dart';
import 'package:myapp/feature/home/bloc/task_event.dart';
import 'package:myapp/feature/home/data/model/task_model.dart';
import 'package:myapp/feature/home/data/repo/task_repo.dart';
import 'package:myapp/feature/home/page/task_list_view.dart';

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return 
    FutureBuilder<Box<TaskModel>>(
      future: Hive.openBox<TaskModel>('tasksBox'),
      builder: (context, value) {
        if (!value.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        return BlocProvider(
          create: (_) => TaskBloc(TaskRepository(value.data!))
            ..add(TaskLoadEvent()),
          child: Scaffold(body:  const TaskListScreen(),
        ));
      },
    );
  }

}
