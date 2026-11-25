import 'package:material_ui/material_ui.dart';

class ItemCategories extends StatelessWidget {
  final String title, icon;
  final Color color;

  // here also pass by named parameter
  const new({super.key, required this.title, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,   // width per category box
      child: Column(
        // Col for here a column then inside here a logo and in the last its category name
        spacing: 5,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color,             // that will take that color which I will given
              shape: BoxShape.circle,
            ),
            child: Image.asset('assets/icons/$icon', color: Colors.white, height: 50, ),   // same as color
          ),
          Text(title),   // same as color
        ],
      ),
    );
  }
}
