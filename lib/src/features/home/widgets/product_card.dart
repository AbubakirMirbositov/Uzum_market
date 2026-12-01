
import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uzum_market/src/core/consts/colors/app_colors.dart';
import 'package:uzum_market/src/features/favourities/provider/provider.dart';
import 'package:uzum_market/src/features/home/widgets/confirm_delete.dart';

class ProductCard extends StatefulWidget {
  final Map product;
  final VoidCallback onDelete;

  const ProductCard({
    super.key,
    required this.product,
    required this.onDelete,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    final imageUrl = widget.product['image']?.toString().trim() ?? '';

    final price = int.tryParse(
          widget.product['price']?.toString().replaceAll(' ', '') ?? '',
        ) ??
        0;

    final monthlyPrice = price ~/ 12;

    final originOrFake =
        widget.product['origin_or_fake']?.toString() ?? '';

    final favoritesProvider = context.watch<FavoritesProvider>();
    final isFavorite = favoritesProvider.isFavorite(widget.product);

    return FlipCard(
      direction: FlipDirection.HORIZONTAL,
      speed: 500,
      front: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: imageUrl.isEmpty
                    ? const Center(
                        child: Icon(
                          Icons.image_outlined,
                          color: AppColors.textSecondary,
                          size: 35,
                        ),
                      )
                    : Image.network(
                        imageUrl,
                        width: double.infinity,
                        fit: BoxFit.contain,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;

                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(
                              Icons.image_not_supported_outlined,
                              color: AppColors.textSecondary,
                              size: 35,
                            ),
                          );
                        },
                      ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.product['name']?.toString() ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 5),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                originOrFake,
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 6,
                vertical: 3,
              ),
              decoration: BoxDecoration(
                color: AppColors.yellow,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                '$monthlyPrice so‘m/oyiga',
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              '$price so‘m',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            Text(
              '${widget.product['oldPrice'] ?? ''} so‘m',
              style: GoogleFonts.poppins(
                fontSize: 10,
                color: AppColors.textSecondary,
                decoration: TextDecoration.lineThrough,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(
                  Icons.star,
                  color: AppColors.yellow,
                  size: 15,
                ),
                const SizedBox(width: 4),
                Text(
                  '${widget.product['rating'] ?? ''}',
                  style: GoogleFonts.poppins(fontSize: 11),
                ),
                const Spacer(),
                Text(
                  'Tap',
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      back: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.product['name']?.toString() ?? '',
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 25),
            IconButton(
              onPressed: () {
                context
                    .read<FavoritesProvider>()
                    .toggleFavorite(widget.product);
              },
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: AppColors.red,
                size: 32,
              ),
            ),
            Text(
              isFavorite ? 'Saved' : 'Add to favorite',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 11,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 20),
            IconButton(
              onPressed: () {
                ConfirmDelete.show(
                  context,
                  onDelete: widget.onDelete,
                );
              },
              icon: const Icon(
                Icons.delete_outline,
                color: AppColors.red,
                size: 30,
              ),
            ),
            Text(
              'Delete product',
              style: GoogleFonts.poppins(
                fontSize: 11,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
