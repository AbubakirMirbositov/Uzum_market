
import 'package:flutter/material.dart';

class HomeBanner extends StatelessWidget {
  const HomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      width: double.infinity,
      child: Image.asset(
        'assets/image/logo.png',
        fit: BoxFit.cover,
      ),
    );
  }
}
