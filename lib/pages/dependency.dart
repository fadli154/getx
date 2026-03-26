import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/controllers/dependency_controller.dart';

class Dependency extends StatelessWidget {
  const Dependency({super.key});

  @override
  Widget build(BuildContext context) {
    final depencencyC = Get.put((DependencyController()));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Works",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Name: ${depencencyC.users["name"]}"),
              Text("Name: ${depencencyC.users["age"]}"),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Get.toNamed('/page-dua');
                },
                child: Text("Page Dua"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
