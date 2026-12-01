
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:uzum_market/src/core/consts/colors/app_colors.dart';
import 'package:uzum_market/src/core/router/app_router.dart';
import 'package:uzum_market/src/features/favourities/provider/provider.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider(),
        ),
      ],
      child: MaterialApp(
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        debugShowCheckedModeBanner: false,
        title: 'Uzum Market',
        theme: ThemeData(
          colorScheme: ColorScheme.light(
            primary: AppColors.primary,
          ),
        ),
        onGenerateRoute: AppRouter.onGenerateRoute,
        initialRoute: AppPages.home,
      ),
    );
  }
}
