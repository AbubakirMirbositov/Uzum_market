
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uzum_market/src/core/consts/colors/app_colors.dart';
import 'package:uzum_market/src/features/favourities/screens/favourities_screen.dart';
import 'package:uzum_market/src/features/home/widgets/catalog.dart';
import 'package:uzum_market/src/features/home/widgets/search.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          'assets/icons/uzum.svg',
          width: 40,
          height: 40,
        ),
        const SizedBox(width: 10),
        Text(
          'uzum market',
          style: GoogleFonts.poppins(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 30),
        Catalog(),
        const SizedBox(width: 20),
        Search(),
        const SizedBox(width: 25),
        SvgPicture.asset(
          'assets/icons/person.svg',
          width: 22,
          height: 22,
        ),
        const SizedBox(width: 8),
        Text(
          'Kirish',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 20),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const FavoritesScreen(),
              ),
            );
          },
          child: SvgPicture.asset(
            'assets/icons/favourity.svg',
            width: 22,
            height: 22,
          ),
        ),
        const SizedBox(width: 20),
        SvgPicture.asset(
          'assets/icons/savat.svg',
          width: 22,
          height: 22,
        ),
        const SizedBox(width: 8),
        Text(
          'Savat',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
