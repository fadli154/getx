import 'package:get/state_manager.dart';

class WorkController extends GetxController {
  var count = 0.obs;

  void change() => count++;

  @override
  void onInit() {
    super.onInit();

    // ever(count, (value) => print("value $count"));
    // once(count, (value) => print("value $count"));
    // interval(
    //   count,
    //   (value) => print("value $count"),
    //   time: Duration(seconds: 5),
    // );
    // debounce(
    //   count,
    //   (value) => print("value $count"),
    //   time: const Duration(seconds: 5),
    // );
  }
}
