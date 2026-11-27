import 'package:flutter/material.dart';
import 'package:uzum_market/src/features/chooses/screens/Category_screen.dart';
import 'package:uzum_market/src/features/home/screens/home_screen.dart';

class AppPages {
  static const String home = '/home';
  static const String muddatliTolov = '/muddatli-tolov';
  static const String elektronika = '/elektronika';
  static const String maishiyTexnika = '/maishiy-texnika';
  static const String kiyim = '/kiyim';
  static const String poyabzallar = '/poyabzallar';
  static const String aksessuarlar = '/aksessuarlar';
  static const String gozallik = '/gozallik';
  static const String salomatlik = '/salomatlik';
  static const String uyRozgor = '/uy-rozgor';
  static const String qurilish = '/qurilish';
  static const String yana = '/yana';
}

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppPages.home:
        return MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        );

      case AppPages.muddatliTolov:
        return MaterialPageRoute(
          builder: (context) => const CategoryScreen(title: 'Muddatli tolov'),
        );

      case AppPages.elektronika:
        return MaterialPageRoute(
          builder: (context) => const CategoryScreen(title: 'Elektronika'),
        );

      case AppPages.maishiyTexnika:
        return MaterialPageRoute(
          builder: (context) => const CategoryScreen(title: 'Maishiy texnika'),
        );

      case AppPages.kiyim:
        return MaterialPageRoute(
          builder: (context) => const CategoryScreen(title: 'Kiyim'),
        );

      case AppPages.poyabzallar:
        return MaterialPageRoute(
          builder: (context) => const CategoryScreen(title: 'Poyabzallar'),
        );

      case AppPages.aksessuarlar:
        return MaterialPageRoute(
          builder: (context) => const CategoryScreen(title: 'Aksessuarlar'),
        );

      case AppPages.gozallik:
        return MaterialPageRoute(
          builder: (context) => const CategoryScreen(title: 'Gozallik va parvarish'),
        );

      case AppPages.salomatlik:
        return MaterialPageRoute(
          builder: (context) => const CategoryScreen(title: 'Salomatlik'),
        );

      case AppPages.uyRozgor:
        return MaterialPageRoute(
          builder: (context) => const CategoryScreen(title: 'Uy-rozgor buyumlari'),
        );

      case AppPages.qurilish:
        return MaterialPageRoute(
          builder: (context) => const CategoryScreen(title: 'Qurilish va tamirlash'),
        );

      case AppPages.yana:
        return MaterialPageRoute(
          builder: (context) => const CategoryScreen(title: 'Yana'),
        );

      default:
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(
              child: Text('Not found 404'),
            ),
          ),
        );
    }
  }
}