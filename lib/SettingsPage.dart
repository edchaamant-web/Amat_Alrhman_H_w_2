import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.settings, size: 50, color: Colors.lightGreen),
          SizedBox(height: 10),
          Text(
            "Setting Page",
            style: TextStyle(color: Colors.green[700], fontSize: 30),
          ),
        ],
      ),
    );
  }
}
