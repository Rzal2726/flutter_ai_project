import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/contact_page_controller.dart';

class ContactPageView extends GetView<ContactPageController> {
  const ContactPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Contacts',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.person_add_alt_1_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search contacts...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) =>
                  controller.filterContacts(value), // Assuming you add this
            ),
          ),

          // Contact List
          Expanded(
            child: Obx(() {
              if (controller.contacts.isEmpty) {
                return _buildEmptyState();
              }

              return ListView.separated(
                padding: const EdgeInsets.only(bottom: 20),
                itemCount: controller.contacts.length,
                separatorBuilder: (context, index) =>
                    const Divider(height: 1, indent: 80),
                itemBuilder: (context, index) {
                  final contact = controller.contacts[index];
                  return _buildContactTile(contact);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildContactTile(var contact) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        radius: 28,
        backgroundColor: Colors.blue[100],
        child: Text(
          contact['name']?[0].toUpperCase() ?? '?',
          style: TextStyle(
            color: Colors.blue[800],
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      title: Text(
        contact['name'] ?? 'Unknown',
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
      subtitle: Text(contact['status'] ?? 'Available'),
      trailing: const Icon(Icons.chevron_right_rounded, color: Colors.grey),
      onTap: () {
        // Navigate to chat or details
        Get.toNamed('/chat', arguments: contact);
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.contacts_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text("No contacts found", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
