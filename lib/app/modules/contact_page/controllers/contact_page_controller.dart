import 'package:get/get.dart';

class ContactPageController extends GetxController {
  //TODO: Implement ContactPageController
  var contacts = <Map<String, String>>[
    {"name": "AI", "status": "Busy"},
  ].obs;

  void filterContacts(String query) {
    // Logic to filter the list based on query
  }
  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
