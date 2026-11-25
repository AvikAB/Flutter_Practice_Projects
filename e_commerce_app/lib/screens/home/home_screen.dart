import 'package:e_commerce_app/screens/home/widgets/item_banner.dart';
import 'package:e_commerce_app/screens/home/widgets/item_categories.dart';
import 'package:e_commerce_app/screens/home/widgets/item_products.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> banners = ['banner1.jpg', 'banner2.jpg', 'banner3.jpg'];
  int currIdx = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(5),
          child: Image.asset('assets/images/logo-design.png'),   // here can't fit the image so uses padding
        ),
        title: Text('E-commerce Platform'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            // Here use badge because Notifications icon will display a notification label (like num count), which is
            // not available in IconButton
            child: Badge(
              label: Text('10'),
              child: Icon(Icons.notifications_outlined, size: 28),
            )
          ),
        ],
      ),
    
      body: ListView(
        children: [
          // Search box:
          Card(
            margin: EdgeInsets.all(15),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(fontWeight: FontWeight(300)),
                prefixIcon: Icon(Icons.search),
                prefixIconColor: Colors.grey,
                suffixIcon: Icon(Icons.filter_list),
                suffixIconColor: Colors.grey,
                contentPadding: EdgeInsets.all(15),  // all eles are in equal position
                border: InputBorder.none,
              ),
            ),
          ),

          // Banner:
          SizedBox(      // pageview takes full screen, for the specific size of it, we use this with the height
            height: 150,
            child: PageView(          // for slide show
              onPageChanged: (value) {   // what will change when page changed occurs
                setState(() {
                  currIdx = value;
                });
              },
              children: [
                ImageBanner(image: 'assets/images/Banner1.jpg'),   // in image_banner we mention that we will pass images thats why it takes the images
                ImageBanner(image: 'assets/images/Banner2.jpg'),
                ImageBanner(image: 'assets/images/Banner3.jpg'),
              ],
            ),
          ),

          // 3 slider dot:
          SizedBox(
            height: 30,
            child: Row(
              spacing: 8,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for(int i=0; i<banners.length; i++)   // for loop for this
                  AnimatedContainer(
                    duration: Duration(milliseconds: 300),    // make it smoother
                    height: currIdx==i ? 12:8,     // that height, width connect the slider & its 3 dots
                    width: currIdx==i ? 12:8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: currIdx==i ? Colors.grey:Colors.grey[400],
                    ),
                  ),
              ],
            ),
          ),

          // Categories & Show All:
          ListTile(
            title: Text('Categories'),
            trailing: Text('SHOW ALL', style: TextStyle(color: Colors.indigo)),
          ),

          // The category list:
          SizedBox(
            height: 100,
            child: ListView(   // a horizontal listview inside a vertical listview, then must use a height to view this, thats why use SizedBox with height
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 10),
              children: [
                ItemCategories(title: 'Beauty', icon: 'Beauty.png', color: Colors.orange),
                ItemCategories(title: 'Baby', icon: 'baby.png', color: Colors.indigo),
                ItemCategories(title: 'Electronics', icon: 'electronics.png', color: Colors.green),
                ItemCategories(title: 'Food', icon: 'food.png', color: Colors.blue),
                ItemCategories(title: 'Medical', icon: 'medical.png', color: Colors.deepOrange),
                ItemCategories(title: 'Kitchen', icon: 'kitchen.png', color: Colors.deepPurple),
              ],
            ),
          ),

          // Products & Show All in ListTile:
          ListTile(
            title: Text('Products', style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: Text('SHOW ALL', style: TextStyle(color: Colors.indigo)),
          ),

          // Products:
          GridView.count(   // this gridview inside a listview, there will be conflict between their scroll
          // so remove gridview's scroll
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),

            crossAxisCount: 2,
            padding: EdgeInsets.symmetric(horizontal: 15),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: [
              ItemProducts(title: 'iPhone 17 pro with Samsung S24 Ultra', price: '5,00000', image: 'product1.jpg'),
              ItemProducts(title: 'Mens Winter Jacket', price: '5,000', image: 'product2.jpg'),
              ItemProducts(title: 'Bextram Multivitamin', price: '5,000', image: 'product3.jpg'),
              ItemProducts(title: 'Kookabura Cricket Ball', price: '8,500', image: 'product4.jpg'),
              ItemProducts(title: 'Mens Winter Jacket', price: '5,000', image: 'product2.jpg'),
              ItemProducts(title: 'Bextram Multivitamin', price: '5,000', image: 'product3.jpg'),
              ItemProducts(title: 'Kookabura Cricket Ball', price: '8,500', image: 'product4.jpg'),
              ItemProducts(title: 'iPhone 17 pro with Samsung S24 Ultra', price: '5,00000', image: 'product1.jpg'),
            ],
          )

        ],
      )
    );
  }
}