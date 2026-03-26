import 'package:get/get.dart';

class HomeController extends GetxController {
  // RxInt count = 0.obs;
  int count = 0;

  void increment() => count++;
  void decrement() => count--;

  void refres() {
    update();
  }
}
