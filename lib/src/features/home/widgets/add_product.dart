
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
                BuildField(price, 'Price'),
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
                if (name.text.isEmpty ||
                    image.text.isEmpty ||
                    rating.text.isEmpty ||
                    price.text.isEmpty) {
                  return;
                }

                await provider.addProduct(
                  name.text,
                  image.text,
                  rating.text,
                  comments.text,
                  price.text,
                );

                if (dialogContext.mounted) {
                  Navigator.pop(dialogContext);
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
