// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/core/theme/app_colors.dart';
import 'package:myapp/feature/home/bloc/task_bloc.dart';
import 'package:myapp/feature/home/bloc/task_event.dart';
import 'package:myapp/feature/home/data/model/task_model.dart';

class TaskCrudOperations extends StatefulWidget {
  TaskCrudOperations({super.key, required this.tasks});
  TaskModel tasks;
  @override
  State<TaskCrudOperations> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskCrudOperations> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String status = 'Pending';

  @override
  void initState() {
    super.initState();
    if (widget.tasks.title.isNotEmpty && widget.tasks.description.isNotEmpty) {
      _titleController.text = widget.tasks.title;
      _descriptionController.text = widget.tasks.description;
      status = widget.tasks.isCompleted ? 'Completed' : 'Pending';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _titleField(),
            const SizedBox(height: 16),
            _descriptionField(),
            const SizedBox(height: 16),
            _statusDropdown(),
            const Spacer(),
            _saveButton(),
          ],
        ),
      ),
    );
  }

  Widget _titleField() {
    return TextField(
      controller: _titleController,
      decoration: InputDecoration(
        labelText: 'Title',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _descriptionField() {
    return TextField(
      controller: _descriptionController,
      maxLines: 4,
      decoration: InputDecoration(
        labelText: 'Description',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _statusDropdown() {
    return DropdownButtonFormField<String>(
      value: status,
      decoration: InputDecoration(
        labelText: 'Status',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: const [
        DropdownMenuItem(value: 'Pending', child: Text('Pending')),
        DropdownMenuItem(value: 'Completed', child: Text('Completed')),
      ],
      onChanged: (value) {
        setState(() {
          status = value!;
        });
      },
    );
  }

  Widget _saveButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          _saveTask();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryLite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text('Save Task'),
      ),
    );
  }

  void _saveTask() {
    if (_titleController.text.isEmpty) return;

    if (widget.tasks.title.isEmpty && widget.tasks.description.isEmpty) {
      context.read<TaskBloc>().add(
        AddTaskEvent(
          TaskModel(
            title: _titleController.text,
            description: _descriptionController.text,
            isCompleted: status == 'Completed' ? true : false,
          ),
        ),
      );
    } else {
      widget.tasks.title = _titleController.text;
      widget.tasks.description = _descriptionController.text;
      widget.tasks.isCompleted = status == 'Completed' ? true : false;
      context.read<TaskBloc>().add(UpdateTaskEvent(widget.tasks));
    }

    Navigator.pop(context);
  }
}
