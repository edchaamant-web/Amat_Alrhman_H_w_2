import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 50,),
        Expanded(child: ListView(
            children: [
              ListTile(
                leading: Icon(Icons.settings),
                title: Text("General"),
              ),
              Divider(
                color: Colors.green[200],
                thickness: 2,
                indent: 30,
                endIndent: 30,
              ),
              ListTile(
                leading: Icon(Icons.color_lens),
                title: Text("Theme"),
              ),
              Divider(
                color: Colors.green[200],
                thickness: 2,
                indent: 30,
                endIndent: 30,
              ),
              ListTile(
                leading: Icon(Icons.storage),
                title: Text("Storage"),
              ),
              Divider(
                color: Colors.green[200],
                thickness: 2,
                indent: 30,
                endIndent: 30,
              ),
              ListTile(
                leading: Icon(Icons.volume_up),
                title: Text("Sound"),
              ),
              Divider(
                color: Colors.green[200],
                thickness: 2,
                indent: 30,
                endIndent: 30,
              ),
              ListTile(
                leading: Icon(Icons.more_horiz),
                title: Text("More"),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
