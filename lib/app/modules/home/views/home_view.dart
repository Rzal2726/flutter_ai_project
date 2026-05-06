import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background Wallpaper ala Smartphone
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              "assets/images/wallpaper_phone.png",
            ), // Ganti dengan asset kamu
            fit: BoxFit.cover,
          ),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black54, Colors.transparent, Colors.black87],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // 1. STATUS BAR (Custom)
              _buildStatusBar(),

              const SizedBox(height: 40),

              // 2. JAM & TANGGAL
              _buildClock(),

              const Spacer(),

              // 3. APP GRID
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 40,
                ),
                child: Wrap(
                  spacing: 25,
                  runSpacing: 25,
                  alignment: WrapAlignment.center,
                  children: [
                    _buildAppIcon(
                      icon: Icons.terminal,
                      label: "Terminal",
                      color: Colors.black,
                      badge: "1",
                      onTap: () => Get.toNamed("/chat-page"),
                    ),
                    _buildAppIcon(
                      icon: Icons.photo_library_rounded,
                      label: "Gallery",
                      color: Colors.purpleAccent,
                      onTap: () {
                        Get.toNamed("/gallery-page");
                      },
                    ),
                    _buildAppIcon(
                      icon: Icons.person_search_rounded,
                      label: "Contacts",
                      color: Colors.orangeAccent,
                      onTap: () {
                        /* Menu Contacts */
                        Get.toNamed("/contact-page");
                      },
                    ),
                    _buildAppIcon(
                      icon: Icons.settings_rounded,
                      label: "Settings",
                      color: Colors.blueGrey,
                      onTap: () {
                        Get.toNamed("/settings-page");
                        /* Menu Settings */
                      },
                    ),
                  ],
                ),
              ),

              // 4. NAVIGATION BAR BAWAH (Opsional)
              const Icon(Icons.maximize, color: Colors.white24, size: 40),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Jam & Tanggal
  Widget _buildClock() {
    return Column(
      children: [
        const Text(
          "20:45",
          style: TextStyle(
            color: Colors.black,
            fontSize: 72,
            fontWeight: FontWeight.w200,
            letterSpacing: 2,
          ),
        ),
        Text(
          "Saturday, March 28",
          style: TextStyle(
            color: Colors.black.withOpacity(0.8),
            fontSize: 18,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }

  // Widget Status Bar Sederhana
  Widget _buildStatusBar() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Icon(
            Icons.signal_cellular_alt_rounded,
            color: Colors.white,
            size: 16,
          ),
          SizedBox(width: 5),
          Icon(Icons.wifi, color: Colors.white, size: 16),
          SizedBox(width: 5),
          Icon(Icons.battery_full_rounded, color: Colors.white, size: 16),
        ],
      ),
    );
  }

  // Widget Ikon Aplikasi
  Widget _buildAppIcon({
    required IconData icon,
    required String label,
    required Color color,
    String? badge,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(0.7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 35),
              ),
              if (badge != null)
                Positioned(
                  right: -2,
                  top: -2,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      badge,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.black, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
