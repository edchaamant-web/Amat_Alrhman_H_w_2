import 'package:flutter/material.dart';

class SearshPage extends StatelessWidget {
  const SearshPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search, size: 50, color: Colors.lightGreen),
          SizedBox(height: 10),
          Text(
            "Searsh Page",
            style: TextStyle(color: Colors.green[700], fontSize: 30),
          ),
        ],
      ),
    );
  }
}
