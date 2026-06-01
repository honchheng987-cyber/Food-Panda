
/*import 'package:flutter/material.dart';
import 'package:food_panda/state_module/counter_logic.dart';
import 'theme_logic.dart';
import 'package:provider/provider.dart';
import 'home_screen.dart';

class CountApp extends StatelessWidget {
  const CountApp({super.key});

  @override
  Widget build(BuildContext context) {

        bool dark = context.watch<ThemeLogic>().dark;
        Color seedColor = Colors.blue;


        double size = context.watch<CounterLogic>().counter.toDouble();

     


    return MaterialApp(
      home: HomeScreen(),
      themeMode:dark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: 18 + size),
        )
  
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
          ),
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: 18 + size),
        )
  
        ),
      );
    
  }
}
*/


import 'package:flutter/material.dart';
import 'counter_logic.dart';
import 'theme_logic.dart';
import 'package:provider/provider.dart';
import 'main_screen.dart';

class CountApp extends StatelessWidget {
  const CountApp({super.key});

  @override
  Widget build(BuildContext context) {

        bool dark = context.watch<ThemeLogic>().dark;
        Color seedColor = Colors.deepOrangeAccent;
        Color secondaryColor = const Color.fromARGB(255, 226, 129, 19);
        Color appBarColor = const Color.fromARGB(255, 202, 114, 21);


        double size = context.watch<CounterLogic>().counter.toDouble();

     


    return MaterialApp(
      home: MainScreen(),
      themeMode:dark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: 18 + size)),

          floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: secondaryColor,
          shape: CircleBorder()
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: appBarColor,
          foregroundColor: Colors.white,
        )
  
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
          ),
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: 18 + size)),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: secondaryColor,
          shape: CircleBorder()
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: appBarColor.withAlpha(250),
          foregroundColor: Colors.white,
        )
        ),
      );
    
  }
}





