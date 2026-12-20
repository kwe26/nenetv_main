import 'package:material_ui/material_ui.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:nenetv/pages/splash.dart';

void main() {
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return M3EMaterialApp(
      title: 'NeneTV',
      data: M3EThemeData.dark(seedColor: const Color(0xFF6750A4)),
      autoTheming: true,
      theme: ThemeData.dark(useMaterial3: true),
      dynamicColoring: true,
      drawUnderSystemBars: true,
      initialTheme: .dark,
      debugShowCheckedModeBanner: false,
      home: const SplashPage(),
    );
  }
}
