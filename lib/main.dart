//import 'package:carthigan_diner/dummy_data.dart';
//import 'package:carthigan_diner/meals_screen.dart';
import 'package:carthigan_diner/tabs_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:carthigan_diner/categories.dart';
// import 'package:google_fonts/google_.fonts.dart';

final theme = ThemeData(useMaterial3: true,
colorScheme: ColorScheme.fromSeed(
  brightness: Brightness.dark,
  seedColor: Color.fromARGB(255, 131, 57, 0),),
textTheme: GoogleFonts.latoTextTheme(),
);

void main () {
runApp(const App());



}


class App extends StatelessWidget {
const App ({super.key});
@override
  Widget build(BuildContext context) {
   return MaterialApp(theme:theme ,home: TabsScreen());
  }


}