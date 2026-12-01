
import 'package:flutter/material.dart';
import 'package:uzum_market/src/core/consts/colors/app_colors.dart';

class HomeBanner extends StatefulWidget {
  const HomeBanner({super.key});

  @override
  State<HomeBanner> createState() => _HomeBannerState();
}

class _HomeBannerState extends State<HomeBanner> {
  final PageController controller = PageController();

  final images = [
    'assets/image/logo.png',
    'assets/image/logo2.png',
    'assets/image/logo3.png',
  ];

  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), autoScroll);
  }

  void autoScroll() async {
    while (mounted) {
      await Future.delayed(const Duration(seconds: 3));

      if (!mounted) return;

      currentIndex = (currentIndex + 1) % images.length;

      await controller.animateToPage(
        currentIndex,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  void changePage(int index) {
    currentIndex = (currentIndex + index) % images.length;

    if (currentIndex < 0) {
      currentIndex = images.length - 1;
    }

    controller.animateToPage(
      currentIndex,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 250,
          width: double.infinity,
          child: PageView.builder(
            controller: controller,
            itemCount: images.length,
            onPageChanged: (index) {
              currentIndex = index;
            },
            itemBuilder: (context, index) {
              return Image.asset(
                images[index],
                fit: BoxFit.cover,
              );
            },
          ),
        ),
        Positioned(
          left: 10,
          top: 0,
          bottom: 0,
          child: Center(
            child: IconButton(
              onPressed: () => changePage(-1),
              icon: const Icon(Icons.arrow_back_ios),
              style: IconButton.styleFrom(
                backgroundColor: AppColors.white,
                foregroundColor: AppColors.black,
              ),
            ),
          ),
        ),
        Positioned(
          right: 10,
          top: 0,
          bottom: 0,
          child: Center(
            child: IconButton(
              onPressed: () => changePage(1),
              icon: const Icon(Icons.arrow_forward_ios),
              style: IconButton.styleFrom(
                backgroundColor: AppColors.white,
                foregroundColor: AppColors.black,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
