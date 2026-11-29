// home_screen.dart

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_training/providers/home_provider.dart';
import 'package:flutter_training/providers/settings_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // know the current state, it is dark if the curr state is same as builtin Dark mode
    final isDark = context.watch<SettingsProvider>().mode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Provider State Management'), 
        centerTitle: true,
        // Add toggle theme in the appbar
        actions: [
          IconButton(
            onPressed: (){
              // Call the function which will toggle the theme
              context.read<SettingsProvider>().toggleTheme();
            }, 
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "${context.watch<HomeProvider>().cnt}",
              style: TextStyle(fontSize: 50),
            ),

            SizedBox(height: 50),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    context.read<HomeProvider>().increment();
                  }, 
                  child: Icon(Icons.add)
                ),
                
                FloatingActionButton(
                  onPressed: () {
                    context.read<HomeProvider>().decrement();
                  }, 
                  child: Icon(Icons.remove)
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
