import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/gallery_page_controller.dart';

class GalleryPageView extends GetView<GalleryPageController> {
  const GalleryPageView({super.key});

  @override
  Widget build(BuildContext context) {
    // Simulasi data CG (nanti bisa dipindah ke controller)
    final List<String> cgList = [
      "assets/images/randomImage.png", // Gambar yang baru dibuat
      "assets/images/ai_potrait_idle.png",
      // Tambahkan asset lainnya di sini
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Konsisten dengan tema gelap
      appBar: AppBar(
        title: const Text(
          'MEMORY_ALBUM',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            fontFamily: 'Courier',
          ),
        ),
        elevation: 0,
        backgroundColor: const Color(0xFF1E293B),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              child: Text(
                "UNLOCKED EVENTS",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 kolom
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 16 / 10, // Rasio layar lebar ala CG
                ),
                itemCount: cgList.length,
                itemBuilder: (context, index) {
                  return _buildCGThumbnail(context, cgList[index], index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCGThumbnail(BuildContext context, String assetPath, int index) {
    return GestureDetector(
      onTap: () => _showFullImage(context, assetPath),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(0.1),
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(assetPath, fit: BoxFit.cover),
              // Overlay Gelap di bawah untuk teks
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 8,
                  ),
                  color: Colors.black54,
                  child: Text(
                    "Memory #${index + 1}",
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi untuk melihat gambar secara full screen
  void _showFullImage(BuildContext context, String assetPath) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Stack(
          alignment: Alignment.center,
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: InteractiveViewer(
                // Bisa di-zoom
                child: Image.asset(assetPath, fit: BoxFit.contain),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 30),
                onPressed: () => Get.back(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
