import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/core/theme/app_colors.dart';
import 'package:myapp/feature/home/bloc/task_bloc.dart';
import 'package:myapp/feature/home/bloc/task_state.dart';
import 'package:myapp/feature/home/data/model/task_model.dart';
import 'package:myapp/feature/home/page/task_crud_operations.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //final bool hasTasks = true; // toggle to false to see empty state
    return SafeArea(
      child: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state is GetTaskLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is GetTaskFailureState) {
            // if (state.tasks.isEmpty) {
            return Center(child: Text(state.message));
            // }
          } else if (state is GetTaskSuccessState) {
            return _buildTaskList(state.tasks, context);
          }
          return const Center(child: Text('Something Went Wrong'));
        },
      ),
    );
  }

  Widget _buildTaskList(List<TaskModel> tasks, BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
        actions: [IconButton(icon: const Icon(Icons.logout), onPressed: () {})],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => TaskCrudOperations(
                tasks: TaskModel(title: "", description: ""),
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: tasks.isNotEmpty ? _taskList(tasks) : _emptyState(),
    );
  }

  Widget _taskList(List<TaskModel> tasks) {
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];

        return _taskCard(
          title: task.title,
          description: task.description,
          status: task.isCompleted ? 'Completed' : 'Pending',
          // trailing: IconButton(
          //   icon: const Icon(Icons.delete, color: AppColors.error),
          //   onPressed: () {
          //     context.read<TaskBloc>().add(DeleteTaskEvent(task));
          //   },
          // ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => TaskCrudOperations(tasks: task),
              ),
            );
          },
        );
      },
    );
  }

  Widget _taskCard({
    required String title,
    required String description,
    required String status,
    required Function onTap,
  }) {
    final bool isCompleted = status == 'Completed';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: isCompleted ? Colors.green[100] : Colors.orange[100],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: isCompleted ? AppColors.success : AppColors.error,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        onTap: onTap(),
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.task_alt, size: 80, color: AppColors.splashColor),
          SizedBox(height: 12),
          Text(
            'No tasks yet',
            style: TextStyle(fontSize: 18, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}
