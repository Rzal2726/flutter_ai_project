import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header BIOS Info
              const Text(
                "DISME_OS V2.0.26 (C) CUBIC CORP\n"
                "PROCESSOR: HYPER-THREADED AI CORE\n"
                "MEMORY TEST: 64512KB OK\n",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Courier',
                  fontSize: 12,
                ),
              ),
              const Divider(color: Colors.white, thickness: 0.5),
              const SizedBox(height: 20),

              // Simulated Boot Logs
              Expanded(
                child: Obx(() {
                  return ListView.builder(
                    itemCount: controller.bootLogs.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          controller.bootLogs[index],
                          style: const TextStyle(
                            color: Colors.white,
                            fontFamily: 'Courier',
                            fontSize: 14,
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),

              // Bottom Status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "INITIALIZING_UPLINK...",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Courier',
                      fontSize: 12,
                    ),
                  ),
                  // Simple blinking cursor effect
                  Obx(
                    () => Opacity(
                      opacity: controller.cursorVisible.value ? 1.0 : 0.0,
                      child: Container(
                        width: 10,
                        height: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
