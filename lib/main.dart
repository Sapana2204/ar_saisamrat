
import 'package:flutter/material.dart';
import 'package:my_new_project/utils/app_theme.dart';
import 'package:my_new_project/utils/routes/routes.dart';
import 'package:my_new_project/utils/routes/routes_names.dart';
import 'package:my_new_project/viewModel/login_viewmodel.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => LoginViewModel(),
        ),
      ],
      child: MaterialApp(
        title: 'MediDesk',
        debugShowCheckedModeBanner: false,

        // Centralized application theme
        theme: AppTheme.lightTheme,

        initialRoute: RouteNames.splashScreen,
        onGenerateRoute: Routes.generateRoutes,
      ),
    );
  }
}
