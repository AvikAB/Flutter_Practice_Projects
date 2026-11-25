import 'package:material_ui/material_ui.dart';

class ImageBanner extends StatelessWidget {
  final String image;   // image because we pass here the images

  const ImageBanner({super.key, required this.image}); // pass by named parameter, thats why required & {} are must

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      margin: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(
          fit: BoxFit.cover, 
          image: AssetImage(image),
        ),
      ),
    );
  }
}
