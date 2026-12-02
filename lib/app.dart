import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/theme/app_theme.dart';
import 'package:mvvm_arc/features/address/view/address_view.dart';
import 'package:mvvm_arc/features/dashboard/views/dashboard_view.dart';
import 'package:mvvm_arc/features/home/view/home_screen.dart';
import 'package:mvvm_arc/features/settings/viewmodel/theme_view_model.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeViewModel>(
      builder: (context, vm, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkThem,
          themeMode: vm.isDark ? ThemeMode.dark : ThemeMode.light,
          home: AddressView(),
        );
      },
    );
  }
}
