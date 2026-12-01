
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uzum_market/src/core/consts/colors/app_colors.dart';
import 'package:uzum_market/src/features/home/provider/home_provider.dart';
import 'package:uzum_market/src/features/home/widgets/add_product.dart';
import 'package:uzum_market/src/features/home/widgets/banner.dart';
import 'package:uzum_market/src/features/home/widgets/choose.dart';
import 'package:uzum_market/src/features/home/widgets/product_grid.dart';
import 'package:uzum_market/src/features/home/widgets/top_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeProvider()..getProducts(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HomeHeader(),
                    const SizedBox(height: 14),
                    Choose(),
                    const SizedBox(height: 14),
                    const HomeBanner(),
                    const SizedBox(height: 20),
                    Text(
                      'Arzon Narxlar',
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Expanded(
                      child: ProductGrid(),
                    ),
                  ],
                ),
              ),
            ),
            floatingActionButton: FloatingActionButton(
              backgroundColor: AppColors.primary,
              onPressed: () {
                AddProductDialog.show(context);
              },
              child: const Icon(
                Icons.add,
                color: AppColors.white,
              ),
            ),
          );
        },
      ),
    );
  }
}
