import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:flutter/material.dart';

class CounterApp extends GetxController{
  var count = 0.obs;

  void increment(){
    count++;
  }

  void decrement(){
    count--;
  }

}

class Counterapp extends StatelessWidget {
  final controller = Get.put(CounterApp());
  // const Counterapp({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("GetX Counter")),
      body: Obx(() =>Center(
          child: Container(
            child: Text('${controller.count}',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),),
          ),
        ),
      ),
      floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
          FloatingActionButton(
            child: Icon(Icons.add),
            onPressed: (){
              controller.increment();
          },),
          SizedBox(height: 10,),
          FloatingActionButton(
            child: Icon(Icons.minimize),
            onPressed: (){
              controller.decrement();
            },),
        ],
      ),
    );
  }
}



