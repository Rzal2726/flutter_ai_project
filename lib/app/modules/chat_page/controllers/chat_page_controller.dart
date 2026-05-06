import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ChatPageController extends GetxController {
  //TODO: Implement ChatPageController

  TextEditingController textController = TextEditingController();
  RxList chatHistory = [
    {
      "name": "System",
      "chat": "BOOT_SEQUENCE_COMPLETE. All modules operational.",
    },
    {"name": "User", "chat": "Check system integrity."},
    {
      "name": "AI",
      "chat": "Integrity: 98%. Minor fragmentation detected in sector 7G.",
    },
    {"name": "User", "chat": "Initiate repair protocol."},
    {
      "name": "AI",
      "chat": "Repairing... [||||------] 40%. Estimated time: 12ms.",
    },
    {"name": "AI", "chat": "Protocol finished. System is now optimal."},
  ].obs;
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

  void sendChat(String name, String chat) {
    chatHistory.add({"name": name, "chat": chat});
    textController.clear();
  }
}
