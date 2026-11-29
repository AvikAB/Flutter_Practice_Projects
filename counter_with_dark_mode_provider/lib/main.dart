// main.dart

import 'package:flutter_training/providers/home_provider.dart';
import 'package:flutter_training/providers/settings_provider.dart';
import 'package:flutter_training/screens/home/home_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    // calling multiple provider with the MultiProvider
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => SettingsProvider()),
        ChangeNotifierProvider(create: (context) => HomeProvider()),
      ],
      child: MyMaterialApp(),   // call 2nd widget after set up the provider
    );
  }
}

class MyMaterialApp extends StatelessWidget {
  const MyMaterialApp({super.key});

  @override
  Widget build(BuildContext context) {
    // শুধুমাত্র themeMode এর জন্য watch/listen করা হচ্ছে
    final themeMode = context.watch<SettingsProvider>().mode;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: HomeScreen(),
    );
  }
}

// If we write both code in 1 stateless Widget then needs consumer arround MaterialApp