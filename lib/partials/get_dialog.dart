import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/controllers/home_controller.dart';

class GetDialog extends StatelessWidget {
  GetDialog({super.key});
  final countController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Getx",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          backgroundColor: Color.fromARGB(255, 17, 59, 117),
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Get.defaultDialog(
                          title: "title",
                          middleText: "message",
                          radius: 60,
                          cancel: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                            ),
                            onPressed: () {
                              Get.back();
                            },
                            child: Icon(Icons.abc_outlined),
                          ),
                        );
                      },
                      child: Text("Show Dialog"),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        Get.snackbar(
                          "title",
                          "message",
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.blue,
                          colorText: Colors.black,
                        );
                      },
                      child: Text("Snackbar"),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                GetBuilder<HomeController>(
                  builder: (controller) => Text("${controller.count}"),
                ),
                // Obx(
                //   () => Text(
                //     "${countController.count}",
                //     style: TextStyle(fontSize: 40),
                //   ),
                // ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        countController.decrement();
                      },
                      child: Text("-", style: TextStyle(fontSize: 30)),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        countController.increment();
                      },
                      child: Text("+", style: TextStyle(fontSize: 30)),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    countController.refres();
                  },
                  child: Text("Refresh Count"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
