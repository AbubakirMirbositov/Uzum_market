import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uzum_market/src/core/consts/colors/app_colors.dart';

class ConfirmDelete {
  static Future<void> show(
    BuildContext context, {
    required VoidCallback onDelete,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.background,
          title: Text(
            'Delete product?',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
          ),
          content: Text(
            'Are you sure you want to delete this product?',
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: Text(
                'Cancel',
                style: GoogleFonts.poppins(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: Text(
                'Delete',
                style: GoogleFonts.poppins(
                  color: AppColors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (result == true) {
      onDelete();
    }
  }
}
