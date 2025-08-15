import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toduapp/coontroller/taskController.dart';

class AddTaskScreen extends StatelessWidget {
    AddTaskScreen ({super.key});
    final taskController controller =  Get.put(taskController());



  @override
  Widget build(BuildContext context) {
     TextTheme text = Theme.of(context).textTheme;
    return   Scaffold(
      appBar: AppBar( automaticallyImplyLeading: true,),
      body:  SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: Column(
              children: [
                Spacer( flex: 3,),
                Text(" No task found ", style: text.headlineMedium,),
                Spacer(flex: 1,),
                TextField(
                   controller: controller.textEditingController,

                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.black12,
                    hint: Text(' Enter Task description'),
                    border: OutlineInputBorder(
                        borderRadius:BorderRadius.circular(20)),

                  ), ),
                SizedBox(height: 25,),
                InkWell(
                  onTap: () {
                    controller.addTask();
                    Get.back();

                  },

                  child: Container(
                    width:double.infinity,
                    height: 38,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color:  Colors.red,
                      borderRadius: BorderRadius.circular(15),


                    ),
                    child:  Text(' Add Task', style: text.bodyMedium! .copyWith(color: Colors.white),),
                  ),
                ),
                 Spacer(flex: 3,),


              ],

            ),
          )),
    );
  }
}
