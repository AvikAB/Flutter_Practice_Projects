import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MyWidget());
  }
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  // controller
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  // Global key for form validation
  //final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  var formKey = GlobalKey<FormState>(); // another way of key declaration

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Avicious World'), backgroundColor: Colors.amber, centerTitle: true),

      body: Form(
        // wrap column with Form
        key: formKey,
        child: Stack(
          children: [
            ListView(
              padding: EdgeInsets.all(12),
              children: [
                SizedBox(height: 100),
                FlutterLogo(size: 100),

                Center(
                  child: Text('Login Here', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
                ),
                SizedBox(height: 5),
                Center(
                  child: Text(
                    'Please Enter your email & password to get started with Avicious World!',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight(300)),
                  ),
                ),

                // mail section:
                TextFormField(
                  controller: email,
                  decoration: InputDecoration(hintText: 'Email', border: OutlineInputBorder()),
                  // validator
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!val.contains('@')) {
                      return 'Invalid Email';
                    }
                    return null; // no error
                  },
                ),

                SizedBox(height: 15),

                // password section:
                TextFormField(
                  controller: password,
                  obscureText: true,
                  obscuringCharacter: '*',
                  decoration: InputDecoration(hintText: 'Password', border: OutlineInputBorder()),
                  // validator
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (val.length <= 8) {
                      return 'Weak Password, enter more!';
                    }
                    return null; // no error
                  },
                ),

                SizedBox(height: 15),

                // Login button:
                SizedBox(
                  // ElevatedButton wrap with SizedBox just I want Login button with full width
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // trigger the validator when login button pressed
                      if (formKey.currentState!.validate()) {
                        // it can be null thats why its hows error use '!' to skip the issue
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.all(13),
                    ),
                    child: Text('Login'),
                  ),
                ),

                SizedBox(height: 10),

                // Forgot password section:
                Row(
                  mainAxisAlignment: MainAxisAlignment.end, // forgot password in last of the row
                  children: [TextButton(onPressed: () {}, child: Text('Forgot Password?'))],
                ),

                SizedBox(height: 155),

                // Register section:
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(padding: EdgeInsets.all(13)),
                    child: Text("Doesn't have an account?, Register Here"),
                  ),
                ),
              ],
            ),

            // Design with positioned:
            Positioned(
              top: -140,
              right: -140,
              child: Container(
                height: 300,
                width: 300,
                decoration: BoxDecoration(color: Colors.indigo.withAlpha(130), shape: BoxShape.circle),
              ),
            ),

            Positioned(
              top: -80,
              right: -80,
              child: Container(
                // the same container's size will change here
                height: 200,
                width: 200,
                decoration: BoxDecoration(color: Colors.indigo.withAlpha(130), shape: BoxShape.circle),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
