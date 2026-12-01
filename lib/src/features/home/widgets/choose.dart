import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:uzum_market/src/core/router/app_router.dart';

class Choose extends StatelessWidget {
  const Choose({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SvgPicture.asset('assets/icons/redcircle.svg'),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppPages.muddatliTolov);
            },
            child: Text('Muddatli tolov'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppPages.elektronika);
            },
            child: Text('Elektronika'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppPages.maishiyTexnika);
            },
            child: Text('Maishiy texnika'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppPages.kiyim);
            },
            child: Text('Kiyim'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppPages.poyabzallar);
            },
            child: Text('Poyabzallar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppPages.aksessuarlar);
            },
            child: Text('Aksessuarlar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppPages.gozallik);
            },
            child: Text('Gozallik va parvarish'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppPages.salomatlik);
            },
            child: Text('Salomatlik'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppPages.uyRozgor);
            },
            child: Text('Uy-rozgor buyumlari'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppPages.qurilish);
            },
            child: Text('Qurilish va tamirlash'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppPages.yana);
            },
            child: Text('Yana'),
          ),
        ],
      ),
    );
  }
}
