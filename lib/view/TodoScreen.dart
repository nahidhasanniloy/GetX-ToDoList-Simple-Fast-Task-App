import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toduapp/coontroller/taskController.dart';
import 'package:toduapp/view/AddTaskScreen.dart';

class TodoScreen extends StatelessWidget {
  TodoScreen({super.key});

  final taskController controller = Get.put(taskController());

  @override
  Widget build(BuildContext context) {
    TextTheme text = Theme.of(context).textTheme;
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      floatingActionButton: InkWell(
        onTap: () {
          Get.to(AddTaskScreen());
        },
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: Colors.red,
          ),
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: Obx(
              () => (controller.taskList.isEmpty)
              ? Center(
            child: Text(
              'No task Here',
              style: text.bodyLarge!.copyWith(color: Colors.red),
            ),
          )
              : Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: ListView.builder(
              itemCount: controller.taskList.length,
              itemBuilder: (context, index) => TaskTile(
                size: size,
                text: text,
                time: controller.taskList[index].taskCreate,
                des: controller.taskList[index].task,
                press: () {
                  controller.deleteTask(controller.taskList[index]);
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TaskTile extends StatelessWidget {
  const TaskTile({
    super.key,
    required this.size,
    required this.text,
    required this.time,
    required this.des,
    required this.press,
  });

  final Size size;
  final TextTheme text;
  final String time;
  final String des;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 5,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          children: [
            // Time box
            Container(
              alignment: Alignment.center,
              width: size.width * 0.2,
              height: double.maxFinite,
              color: Colors.green,
              child: Text(
                time,
                style: text.headlineMedium!.copyWith(color: Colors.white),
              ),
            ),
            // Task description
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  des,
                  style: text.bodyMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            // Delete button
            GestureDetector(
              onTap: press,
              child: Container(
                alignment: Alignment.center,
                width: size.width * 0.15,
                height: double.maxFinite,
                color: Colors.red,
                child: const Icon(Icons.delete, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
