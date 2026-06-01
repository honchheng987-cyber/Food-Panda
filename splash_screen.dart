import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; 
import 'theme_logic.dart';
import 'gridstyle_logic.dart';
import 'count_app.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  
  Future _loadData() async {
    await Future.delayed(Duration(seconds: 2), () {});
    if (mounted) {
      await context.read<ThemeLogic>().readTheme();
    }
    if (mounted) {
      await context.read<GridstyleLogic>().readStyle();
    }
  }

  late Future _futureData = _loadData();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: FutureBuilder(
            future: _futureData,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(snapshot.error.toString()),
                    FilledButton(
                      onPressed: () {
                        setState(() {
                          _futureData = _loadData();
                        });
                      },
                      child:Text("RETRY"),
                    ), // FilledButton
                  ],
                ); // Column
              }
              if (snapshot.connectionState == ConnectionState.done) {
                return const CountApp();
              } else {
                return _buildLoading();
              }
            },
          ), // FutureBuilder
        ), // Center
      ), // Scaffold
    ); // MaterialApp
  }

  Widget _buildLoading() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset("images/brid logo.png", height: 300,),
        ), // Padding
         CircularProgressIndicator(),
      ],
    ); // Column
  }
}

