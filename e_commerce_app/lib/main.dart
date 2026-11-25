import 'package:e_commerce_app/screens/home/home_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.blueGrey[100],
        appBarTheme: AppBarTheme(backgroundColor: Colors.white),
        cardTheme: CardThemeData(color: Colors.white),
      ),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.dark,
      home: HomeScreen(),    // same method's name will be here from diff dart file
    );
  }
}
