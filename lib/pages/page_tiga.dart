import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';
import 'package:getx/controllers/dependency_controller.dart';

class PageTiga extends StatelessWidget {
  PageTiga({super.key});

  final pagePageTigaC = Get.find<DependencyController>();

  @override
  Widget build(BuildContext context) {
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
              Text("Page Tiga"),
              SizedBox(height: 20),
              Text("Name: ${pagePageTigaC.users["name"]}"),
              Text("Name: ${pagePageTigaC.users["age"]}"),
            ],
          ),
        ),
      ),
    );
  }
}
