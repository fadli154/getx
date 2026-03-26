import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/controllers/dependency_controller.dart';
import 'package:getx/pages/dependency.dart';
import 'package:getx/pages/page_dua.dart';
import 'package:getx/pages/page_tiga.dart';
// import 'package:getx/pages/works.dart';
// import 'package:getx/partials/get_dialog.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  final depencencyC = Get.put(() => DependencyController());

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              Get.to(Dependency());
            },
            child: Text("dependency"),
          ),
        ),
      ),
      getPages: [
        GetPage(name: "/page-dua", page: () => PageDua()),
        GetPage(name: "/page-tiga", page: () => PageTiga()),
      ],
    );
  }
}
