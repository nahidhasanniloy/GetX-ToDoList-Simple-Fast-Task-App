import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toduapp/model/Task.dart';

class taskController extends GetxController {

  final _taskList = <Task>[].obs;
  List<Task> get taskList => _taskList;

  TextEditingController? textEditingController;

  @override
  void onInit() {
    super.onInit();
    textEditingController = TextEditingController();
  }

  @override
  void onClose() {
    textEditingController?.dispose();
    super.onClose();
  }

  void addTask() {
    String txt = textEditingController!.text.trim();
    if (txt.isEmpty) return;

    DateTime time = DateTime.now();
    _taskList.add(Task(txt, time.day.toString()));
    textEditingController!.clear();
  }

  void deleteTask(Task task) {
    _taskList.remove(task);
  }
}
