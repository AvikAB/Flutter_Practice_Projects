import 'package:material_ui/material_ui.dart';

class ItemProducts extends StatelessWidget {
  final String title, price, image;
  const new({super.key, required this.title, required this.price, required this.image});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(     // Col because it takes a pic then its title & subtitle
        children: [
          Flexible(
            child: ClipRRect(         // Rounded Card's rectangle
              borderRadius: BorderRadius.circular(8), // handle image's border radius
              child: Image.asset('assets/images/$image', width: double.infinity, fit: BoxFit.cover),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(          // we need to padding between two texts, thats why take Col & wrap with padding
              spacing: 5,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text('Price: $price BDT'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
