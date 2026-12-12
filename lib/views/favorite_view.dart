// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favorite_controller.dart';

class FavoriteView extends StatelessWidget {
  const FavoriteView({super.key});

  @override
  Widget build(BuildContext context) {
    final FavoriteController controller = Get.put(FavoriteController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Button Example'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    children: [
                      Obx(
                        () => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: controller.isFavorite.value
                                ? Colors.red.shade50
                                : Colors.grey.shade100,
                          ),
                          child: IconButton(
                            iconSize: 72,
                            icon: Icon(
                              controller.isFavorite.value
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: controller.isFavorite.value
                                  ? Colors.red
                                  : Colors.grey,
                            ),
                            onPressed: controller.toggleFavorite,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Obx(
                        () => Text(
                          controller.isFavorite.value
                              ? '❤️ Added to Favorites'
                              : '🤍 Not Favorited',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: controller.isFavorite.value
                                ? Colors.red
                                : Colors.grey.shade700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Obx(
                        () => Text(
                          controller.isFavorite.value
                              ? 'Tap the heart icon to remove from favorites.'
                              : 'Tap the heart icon to mark as favorite.',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Obx(
                () => ElevatedButton.icon(
                  onPressed: controller.toggleFavorite,
                  icon: Icon(
                    controller.isFavorite.value
                        ? Icons.heart_broken
                        : Icons.favorite,
                  ),
                  label: Text(
                    controller.isFavorite.value
                        ? 'Remove Favorite'
                        : 'Mark as Favorite',
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    backgroundColor: controller.isFavorite.value
                        ? Colors.red.shade100
                        : Theme.of(context).colorScheme.primaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
