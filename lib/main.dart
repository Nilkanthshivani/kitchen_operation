import 'package:flutter/material.dart';
import 'package:kitchen_operation/core/routes/app_routes.dart';
import 'package:kitchen_operation/views/screens/schedule_screen.dart';
import 'package:provider/provider.dart';
import 'provider/theme_provider.dart';
import 'viewmodels/kitchen_operation_viewmodel.dart';
import 'core/theme/app_theme.dart';
import 'views/screens/kitchen_operation_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(
          create: (_) => KitchenOperationViewModel(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Kitchen Operation',

      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeProvider.themeMode,
      routes: {AppRoutes.schedule: (context) => const ScheduleScreen()},
      home: const KitchenOperationScreen(),
    );
  }
}
