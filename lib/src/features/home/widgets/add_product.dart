
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uzum_market/src/features/home/provider/home_provider.dart';
import 'package:uzum_market/src/features/home/widgets/build.dart';

class AddProductDialog {
  static void show(BuildContext context) {
    final name = TextEditingController();
    final image = TextEditingController();
    final rating = TextEditingController();
    final comments = TextEditingController();
    final price = TextEditingController();
    final oldPrice = TextEditingController();
    final originOrFake = TextEditingController();

    final provider = context.read<HomeProvider>();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            'Add Product',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                BuildField(name, 'Product name'),
                BuildField(image, 'Image URL'),
                BuildField(rating, 'Rating'),
                BuildField(comments, 'Comments'),
                BuildField(oldPrice, 'Old price'),
                BuildField(price, 'Price'),
                BuildField(originOrFake, 'Original or Fake'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final imageUrl = image.text.trim();

                if (name.text.trim().isEmpty ||
                    imageUrl.isEmpty ||
                    rating.text.trim().isEmpty ||
                    comments.text.trim().isEmpty ||
                    oldPrice.text.trim().isEmpty ||
                    price.text.trim().isEmpty ||
                    originOrFake.text.trim().isEmpty) {
                  return;
                }

                try {
                  await provider.addProduct(
                    name.text.trim(),
                    imageUrl,
                    rating.text.trim(),
                    comments.text.trim(),
                    oldPrice.text.trim(),
                    price.text.trim(),
                    originOrFake.text.trim(),
                  );

                  if (dialogContext.mounted) {
                    Navigator.pop(dialogContext);
                  }
                } catch (e) {
                  if (dialogContext.mounted) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      SnackBar(
                        content: Text('Error: $e'),
                      ),
                    );
                  }
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
