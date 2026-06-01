// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'gridstyle_logic.dart';
import 'theme_logic.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final pic = 
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBDuHOpLcfyMRudDDlPM0CsPvwMt1UeYD5Iw&s";

    bool dark = context.watch<ThemeLogic>().dark;
    bool gridStyle = context.watch<GridstyleLogic>().gridStyle;

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0), 
            child: Center( 
              child: CircleAvatar(
                radius: 65, 
                backgroundColor: Colors.white, 
                child: Padding(
                  padding: const EdgeInsets.all(18.0), 
                  child: Image.asset(
                    "images/brid logo.png", 
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
          const Divider(),
          Card(
            child: ListTile(
              leading: const Icon(Icons.lightbulb),
              title: Text("Switched to ${dark ? "Dark" : "Light"} Mode"),
              trailing: Icon(dark ? Icons.dark_mode : Icons.light_mode),
              onTap: () {
                context.read<ThemeLogic>().toggleDark();
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.style),
              title: Text("Switched to ${gridStyle ? "Grid" : "List"} Style"),
              trailing: Icon(gridStyle ? Icons.grid_view : Icons.list),
              onTap: () {
                context.read<GridstyleLogic>().toggleStyle();
              },
            ),
          ),
        ],
      ),
    );
  }
}