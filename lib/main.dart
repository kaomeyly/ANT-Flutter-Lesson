import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/Testimage/image_picker_ex.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.spaceGroteskTextTheme(),
      ),
      home: ImagePickerEx(),
      debugShowCheckedModeBanner: false, //use for don't show bulid red
    );
  }
}
//Hot reload use for update in flie use r-in terminal
//Hot restart use R in terminal and restart
//quit -q in terminal use for clear
//scaffold that's mean screen if don't have screen
//When design in body and home use for change
//Big letter not widget
//Start Big letter widget
