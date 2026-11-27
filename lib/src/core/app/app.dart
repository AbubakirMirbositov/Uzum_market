import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:uzum_market/src/core/consts/colors/app_colors.dart';
import 'package:uzum_market/src/core/router/app_router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      debugShowCheckedModeBanner: false,
      title: 'Uzum Market',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.light(
          primary: AppColors.primary,
        ),
      ),
      onGenerateRoute: AppRouter.onGenerateRoute,
      initialRoute: AppPages.home,
    );
  }
}