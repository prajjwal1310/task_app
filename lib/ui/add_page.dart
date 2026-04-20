import 'package:di_practice/framework/controller/home/home_controller.dart';
import 'package:di_practice/framework/repository/task/task_model.dart';
import 'package:di_practice/ui/switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddPage extends StatelessWidget {
  final TaskModel? taskObj;

  const AddPage({super.key, this.taskObj});

  @override
  Widget build(BuildContext context) {
    final TextEditingController title = TextEditingController();
    taskObj != null ? title.text = taskObj!.title : null;

    return Scaffold(
      appBar: AppBar(title: Text("Add Task"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(width: 300, child: TextField(controller: title)),
            SwitchCode(),
            Consumer(
              builder: (context, ref, child) {
                final homeController = ref.watch(homeProviderController);

                return ElevatedButton(
                  onPressed: () {
                    if (title.text.trim().isNotEmpty) {
                      if (taskObj == null) {
                        homeController.addTasks(TaskModel(title: title.text, isDone: homeController.isCompleted));
                      } else {
                        homeController.updateTasks(taskObj!.id, title.text, homeController.isCompleted);
                      }
                      homeController.resetSwitch();
                      Navigator.pop(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Type something first"), duration: Duration(milliseconds: 500)),
                      );
                    }
                  },
                  child: Text("Add"),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}