import 'package:di_practice/framework/controller/home/home_controller.dart';
import 'package:di_practice/ui/add_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  @override
  ConsumerState<Home> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      ref.read(homeProviderController).getAllTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    final homeController = ref.watch(homeProviderController);

    return Scaffold(
      appBar: AppBar(title: Text("Task"), centerTitle: true),
      body: homeController.allTasks.isNotEmpty
          ? ListView(
              children: homeController.allTasks.map((e) {
                return ListTile(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => AddPage(taskObj: e)));
                  },
                  leading: Text(e.title),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(e.isDone ? "Completed" : "Incomplete"),
                      IconButton(onPressed: () {
                        homeController.deleteTasks(e.id);
                      }, icon: Icon(Icons.delete)),
                    ],
                  ),
                );
              }).toList(),
            )
          : Center(
              child: Text("No Data Found", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => AddPage()));
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
