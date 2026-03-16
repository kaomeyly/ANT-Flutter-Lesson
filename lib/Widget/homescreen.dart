import 'package:flutter/material.dart';
class Homescreen extends StatelessWidget {
  const Homescreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 119, 210, 122),
      // backgroundColor: Colors.black,
      body: SafeArea(
        child: Text(
            'Hello World this is my first design ggggg ggggg gggg Hello World this is my first design ggggg ggggg gggg Hello World this is my first design ggggg ggggg gggg  !!!',
            textAlign: TextAlign.left,//use for style text in center
            maxLines: 2,//use for control tam letter
            overflow: TextOverflow.ellipsis,//use for give ...
            style: TextStyle(
              fontSize: 20.5,        // Text size
              fontWeight: FontWeight.w500, // Bold text //w500 use for control font bold
              // color: const Color.fromARGB(255, 188, 111, 202),  // Text color//Custom color
              color: const Color.fromARGB(255, 199, 115, 214),//use [500] for control color //material color
              backgroundColor: const Color.fromARGB(255, 211, 219, 211),
              // wordSpacing: 20, //use for space word
              // letterSpacing: 30,//use for sapce letter
              // height: 1,//use for space height
              // decoration: TextDecoration.underline,//use for x 
              // decorationColor: Colors.red,//use for style color give decortation
              // decorationThickness: 5,//use for style font give decortation
              // decorationStyle: TextDecorationStyle.wavy//use for style underline give decortation
            ), 
        ),
      ),
    );
  }
}
//ctrl . use for show everything
//material color : Colors.blue
//Custom color : Color(hexcolor_code)
