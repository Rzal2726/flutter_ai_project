import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/chat_page_controller.dart';

class ChatPageView extends GetView<ChatPageController> {
  const ChatPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // Allows background to sit under AppBar
      appBar: AppBar(
        title: const Text(
          '//TERMINAL_LOG_V2.0',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
            fontFamily: 'Courier',
            fontSize: 18,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.black.withOpacity(0.7),
        foregroundColor: Colors.greenAccent,
        centerTitle: true,
        shape: const Border(
          bottom: BorderSide(color: Colors.greenAccent, width: 0.5),
        ),
      ),
      body: Stack(
        children: [
          // 1. Background Image
          Positioned.fill(
            child: Image.asset("assets/images/chatBg.jpg", fit: BoxFit.cover),
          ),
          // 2. Dark Overlay with slight scanline effect feel
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.6)),
          ),
          // 3. Main Content
          Column(
            children: [
              Expanded(
                child: Obx(() {
                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 100, 12, 20),
                    itemCount: controller.chatHistory.length,
                    itemBuilder: (context, index) {
                      final chatData = controller.chatHistory[index];
                      final bool isMe = chatData["name"] == "User";
                      return _buildCyberBubble(
                        chatData["name"] ?? "",
                        chatData["chat"] ?? "",
                        isMe,
                      );
                    },
                  );
                }),
              ),
              _buildTerminalInputArea(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCyberBubble(String name, String chat, bool isMe) {
    final accentColor = isMe ? Colors.cyanAccent : Colors.greenAccent;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          if (!isMe) _buildAvatar("assets/images/ai_potrait_idle.png"),
          const SizedBox(width: 8),
          Flexible(
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(15),
                topRight: const Radius.circular(15),
                bottomLeft: Radius.circular(isMe ? 15 : 0),
                bottomRight: Radius.circular(isMe ? 0 : 15),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.4),
                    border: Border.all(
                      color: accentColor.withOpacity(0.5),
                      width: 1,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(15),
                      topRight: const Radius.circular(15),
                      bottomLeft: Radius.circular(isMe ? 15 : 0),
                      bottomRight: Radius.circular(isMe ? 0 : 15),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isMe ? "> USER_ACCESS" : "> ${name.toUpperCase()}",
                        style: TextStyle(
                          fontFamily: 'Courier',
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: accentColor,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        chat,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          if (isMe)
            const Icon(
              Icons.account_circle,
              color: Colors.cyanAccent,
              size: 30,
            ),
        ],
      ),
    );
  }

  Widget _buildAvatar(String path) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.greenAccent, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.greenAccent.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: CircleAvatar(
        radius: 22,
        backgroundColor: Colors.black,
        backgroundImage: AssetImage(path),
      ),
    );
  }

  Widget _buildTerminalInputArea() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        border: const Border(
          top: BorderSide(color: Colors.greenAccent, width: 0.5),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            const Text(
              ">",
              style: TextStyle(
                color: Colors.greenAccent,
                fontSize: 20,
                fontFamily: 'Courier',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: controller.textController,
                style: const TextStyle(
                  color: Colors.greenAccent,
                  fontFamily: 'Courier',
                ),
                cursorColor: Colors.greenAccent,
                decoration: InputDecoration(
                  hintText: "WAITING_FOR_INPUT...",
                  hintStyle: TextStyle(
                    color: Colors.greenAccent.withOpacity(0.3),
                  ),
                  border: InputBorder.none,
                ),
                onSubmitted: (value) => controller.sendChat("User", value),
              ),
            ),
            IconButton(
              onPressed: () =>
                  controller.sendChat("User", controller.textController.text),
              icon: const Icon(Icons.bolt, color: Colors.greenAccent),
            ),
          ],
        ),
      ),
    );
  }
}
