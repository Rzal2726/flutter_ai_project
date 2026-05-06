import 'package:get/get.dart';

class SplashController extends GetxController {
  //TODO: Implement SplashController

  var bootLogs = <String>[].obs;
  var cursorVisible = true.obs;

  final List<String> _rawLogs = [
    "> SEARCHING FOR BOOT SECTOR...",
    "> LOADING KERNEL_MODULES...",
    "> INITIALIZING GRAPHICS_DRIVER [OK]",
    "> MOUNTING VIRTUAL_DRIVE_C...",
    "> ESTABLISHING NEURAL_LINK...",
    "> BYPASSING FIREWALL...",
    "> DECRYPTING USER_PROFILE...",
    "> ACCESS GRANTED.",
    "> STARTING DISME OS V.0.1",
  ];

  @override
  void onInit() {
    super.onInit();
    _startBootSequence();
    _startCursorBlink();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void _startBootSequence() async {
    for (var log in _rawLogs) {
      await Future.delayed(const Duration(milliseconds: 400));
      bootLogs.add(log);
    }

    // Wait a second at the end before navigating
    await Future.delayed(const Duration(seconds: 1));
    Get.offNamed('/home'); // Navigate to your main page
  }

  void _startCursorBlink() {
    Stream.periodic(const Duration(milliseconds: 500)).listen((_) {
      cursorVisible.toggle();
    });
  }
}
