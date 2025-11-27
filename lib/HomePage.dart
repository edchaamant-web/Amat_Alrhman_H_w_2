import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.home, size: 50, color: Colors.lightGreen),
          SizedBox(height: 10),
          Text(
            "My Home Page",
            style: TextStyle(color: Colors.green[700], fontSize: 30),
          ),
        ],
      ),
    );
  }
}
