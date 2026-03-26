import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/route_manager.dart';
import 'package:getx/controllers/dependency_controller.dart';

class PageDua extends StatelessWidget {
  PageDua({super.key});

  final pageDuaC = Get.find<DependencyController>();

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
              Text("Page Dua"),
              SizedBox(height: 20),
              Text("Name: ${pageDuaC.users["name"]}"),
              Text("Name: ${pageDuaC.users["age"]}"),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Get.offAllNamed('/page-tiga');
                },
                child: Text("Page Tiga"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
