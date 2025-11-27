import 'package:flutter/material.dart';

class AccontPage extends StatelessWidget {
  const AccontPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.face, size: 50, color: Colors.lightGreen),
          SizedBox(height: 10),
          Text(
            "Account Page",
            style: TextStyle(color: Colors.green[700], fontSize: 30),
          ),
        ],
      ),
    );
  }
}
