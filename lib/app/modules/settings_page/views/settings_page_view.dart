import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/settings_page_controller.dart';

class SettingsPageView extends GetView<SettingsPageController> {
  const SettingsPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Pure black for that OLED terminal look
      appBar: AppBar(
        title: const Text(
          'SYS_CONFIG_V1',
          style: TextStyle(
            fontFamily: 'Courier',
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.greenAccent,
        elevation: 0,
        shape: const Border(
          bottom: BorderSide(color: Colors.greenAccent, width: 0.5),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionHeader("USER_PROFILE"),
          _buildTerminalTile(
            icon: Icons.person_outline,
            title: "USERNAME",
            subtitle: "User_Admin_01",
            onTap: () {},
          ),

          const SizedBox(height: 24),
          _sectionHeader("SYSTEM_TUNING"),
          _buildTerminalSwitch(
            title: "DARK_MODE_OVERRIDE",
            value: true,
            onChanged: (val) {},
          ),
          _buildTerminalSwitch(
            title: "NOTIF_DUMP_STREAM",
            value: false,
            onChanged: (val) {},
          ),
          _buildTerminalTile(
            icon: Icons.security,
            title: "ENCRYPTION_KEYS",
            subtitle: "AES-256 Enabled",
            onTap: () {},
          ),

          const SizedBox(height: 24),
          _sectionHeader("TERMINAL_INFO"),
          _buildTerminalTile(
            icon: Icons.info_outline,
            title: "VERSION",
            subtitle: "Build 2.0.26_Stable",
            onTap: null, // Makes it read-only
          ),

          const SizedBox(height: 40),
          // Logout / Shutdown Button
          _buildActionButton(
            title: "SHUTDOWN_SESSION",
            color: Colors.redAccent,
            onTap: () => _showLogoutDialog(),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
      child: Text(
        "// $title",
        style: const TextStyle(
          color: Colors.greenAccent,
          fontFamily: 'Courier',
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildTerminalTile({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: Colors.greenAccent),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontFamily: 'Courier',
          fontSize: 14,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: Colors.greenAccent.withOpacity(0.5),
          fontSize: 12,
        ),
      ),
      trailing: onTap != null
          ? const Icon(
              Icons.arrow_forward_ios,
              color: Colors.greenAccent,
              size: 14,
            )
          : null,
      shape: Border(
        bottom: BorderSide(color: Colors.greenAccent.withOpacity(0.1)),
      ),
    );
  }

  Widget _buildTerminalSwitch({
    required String title,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      activeColor: Colors.greenAccent,
      activeTrackColor: Colors.greenAccent.withOpacity(0.3),
      inactiveThumbColor: Colors.grey,
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontFamily: 'Courier',
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          border: Border.all(color: color),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: color,
              fontFamily: 'Courier',
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    Get.defaultDialog(
      backgroundColor: Colors.grey[900],
      title: "TERMINATE?",
      titleStyle: const TextStyle(
        color: Colors.redAccent,
        fontFamily: 'Courier',
      ),
      middleText: "Are you sure you want to end the current session?",
      middleTextStyle: const TextStyle(color: Colors.white),
      textConfirm: "YES",
      textCancel: "NO",
      confirmTextColor: Colors.white,
      buttonColor: Colors.redAccent,
      onConfirm: () => Get.back(),
    );
  }
}
