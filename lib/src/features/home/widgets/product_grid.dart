
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uzum_market/src/core/consts/colors/app_colors.dart';
import 'package:uzum_market/src/features/home/provider/home_provider.dart';
import 'package:uzum_market/src/features/home/widgets/product_card.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(
      builder: (context, provider, child) {
        if (provider.status == HomeStatus.loading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (provider.status == HomeStatus.error) {
          return Center(
            child: ElevatedButton(
              onPressed: provider.getLaptops,
              child: const Text('Try again'),
            ),
          );
        }

        if (provider.data.isEmpty) {
          return Center(
            child: Text(
              'No products yet',
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: AppColors.textSecondary,
              ),
            ),
          );
        }

        return GridView.builder(
          itemCount: provider.data.length,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            final product = provider.data[index];

            return ProductCard(
              product: product,
              onDelete: () {
                provider.deleteProduct(
                  product['id'].toString(),
                );
              },
            );
          },
        );
      },
    );
  }
}
