import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practice/controller/homecontroller.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final Homecontroller controller = Get.put(Homecontroller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Page")),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      controller.increment();
                    },
                    icon: const Icon(Icons.add, size: 40),
                  ),
                  Text("counter", style: const TextStyle(fontSize: 30)),
                  Center(
                    child: Text(
                      style: const TextStyle(fontSize: 30),
                      "${controller.counter.value}",
                    ),
                  ),
                  IconButton(
                    onPressed: () { 
                      controller.decrement();
                    },
                    icon: const Icon(Icons.remove, size: 40),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
