import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'core/locator/injectable.dart';
import 'core/navigation/routes.dart';
import 'core/theme/theme.dart';

void main() async {
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilPlusInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'Fwayé',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,

          themeAnimationDuration: const Duration(milliseconds: 600),
          themeAnimationCurve: Curves.easeInOutCubic,
          routerDelegate: getIt<AppRouter>().delegate(),
          routeInformationParser: getIt<AppRouter>().defaultRouteParser(),
          routeInformationProvider: getIt<AppRouter>().routeInfoProvider(),
        );
      },
    );
  }
}
