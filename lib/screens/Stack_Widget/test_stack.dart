import 'package:flutter/material.dart';

class TestStack extends StatelessWidget {
  const TestStack({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          //sized mis use oy dak box ng mean width and height and use ban 2 Container and Sized box
          width: 400,
          height: 400,
          color: Colors.grey[400],
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                // top: 100,
                // bottom: 20,
                // right: 30,
                child: Container(
                  width: 200,
                  height: 200,
                  color: Colors.lightBlue,
                ),
              ),
              Positioned(
                top: 20,
                child: Container(
                  width: 150,
                  height: 150,
                  color: Colors.deepPurple,
                ),
              ),
              Positioned(
                bottom: 30,
                left: 30,
                child: Container(
                  width: 100,
                  height: 100,
                  color: Colors.pinkAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
//Positioned use for change chid simlarly to expanded
//Positioned trov ka size doj jea width and column
