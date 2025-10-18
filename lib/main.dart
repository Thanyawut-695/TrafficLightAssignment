import 'package:flutter/material.dart';
import 'package:wk6/pages/animated.dart';
import 'package:wk6/pages/profile.dart';
import 'package:wk6/pages/setting_page.dart';
import 'package:wk6/pages/traffic_animated.dart';
import './pages/simple_customwidget.dart';
import './pages/scoreboard.dart';
import 'constant/theme_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme () {
    setState(() {
      _themeMode = (_themeMode == ThemeMode.light) ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      darkTheme: darkTheme,
      theme: lightTheme,
      // home: MyProfileCard(switchMode: toggleTheme),
      // home: MyAnimated(),
      home: MyTrafficAnimated()
      // home: SettingPage(),
    );
  }
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       // darkTheme: ThemeData.dark().copyWith(
//       //   scaffoldBackgroundColor: Colors.blueGrey[900],
//       //   textTheme: TextTheme(
//       //     bodyMedium: TextStyle(color: Colors.white),
//       //   ),
//       //   appBarTheme: AppBarTheme(backgroundColor: Colors.grey[800])
//       // ),
//       // themeMode: ThemeMode.system,
//       // theme: ThemeData.light().copyWith(
//       //   scaffoldBackgroundColor: Colors.white,
//       //   textTheme: TextTheme(
//       //     bodyMedium: TextStyle(color: Colors.black),
//       //   ),
//       //   appBarTheme: AppBarTheme(backgroundColor: Colors.blue),
//       // ),


//       // theme: ThemeData(
//       //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       //   textTheme: TextTheme(
//       //     bodyMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//       //     titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//       //   )
//       // ),


//       darkTheme: ThemeData.dark().copyWith(
//         scaffoldBackgroundColor: Colors.white,
//         textTheme: TextTheme(
//           titleMedium: TextStyle(color: Colors.white),
//         ),
//         appBarTheme: AppBarTheme(titleTextStyle: TextStyle(color: Colors.white))
//       ),
//       themeMode: ThemeMode.dark,
//       theme: ThemeData.light().copyWith(

//       ),

//       debugShowCheckedModeBanner: false,
//       // home: SimpleCustomWidget(),
//       // home: ScoreBoard(),
//       home: MyProfileCard(),
//     );
//   }
// }