import 'package:flutter/material.dart';
import 'HomePage.dart'; // تأكد من المسار الصحيح لصفحة HomePage

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Login Page',
          style: TextStyle(
            color: Colors.green[900],
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: Colors.green[500],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller1,
              decoration: InputDecoration(
                label: Text(
                  'Enter your name',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),
                labelStyle: TextStyle(), // لون النص العادي
                floatingLabelStyle: TextStyle(color: Colors.green[900]),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.green,
                    width: 2,
                  ), // لون الإطار
                  borderRadius: BorderRadius.circular(12), // حواف مستديرة
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.green.shade700,
                    width: 2,
                  ), // عند التركيز
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _controller2,
              decoration: InputDecoration(
                label: Text(
                  'Your name is',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
                labelStyle: TextStyle(color: Colors.grey), // لون النص العادي
                floatingLabelStyle: TextStyle(color: Colors.green[900]),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.green,
                    width: 2,
                  ), // لون الإطار
                  borderRadius: BorderRadius.circular(12), // حواف مستديرة
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.green.shade700,
                    width: 2,
                  ), // عند التركيز
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  child: Text('Print Your name'),
                  onPressed: () {
                    _controller2.text = _controller1.text;
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                ElevatedButton(
                  child: Text('Next Page'),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HomePage(name: _controller1.text),
                      ),
                    ).then((_) {
                      // يُنادى عند العودة من الصفحة الثانية
                      _controller1.clear();
                      _controller2.clear();
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
