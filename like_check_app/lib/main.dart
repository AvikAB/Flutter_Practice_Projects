import 'package:flutter/material.dart';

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
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(),
    );
  }
}


class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State createState() => MyHomePageState(); 
}

class MyHomePageState extends State <MyHomePage> {

  var isLiked = false;
  void changeLike(){
    setState(() {
      isLiked = !isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Like Checker',
          style: TextStyle(
            color: Colors.yellow,
            fontSize: 23.0,
            fontWeight: FontWeight.bold,


          ),
        ),
        backgroundColor: Colors.blue,
        //centerTitle: true,
      ),


      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Your Like: ${isLiked ? 'Yes' : 'No'}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => changeLike(),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Icon(
                  isLiked ? Icons.favorite : Icons.favorite_border,
                  color: isLiked ? Colors.red : Colors.grey,
                  size: 48.0,
                ),
              ),
            ),
          ],
        ),
      ),


    );
  }
}