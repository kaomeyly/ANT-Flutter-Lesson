import 'package:flutter/material.dart';

class ColumnEx extends StatelessWidget {
  const ColumnEx({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Column(
          //use for papre layout and column jea child
          mainAxisAlignment: MainAxisAlignment.start, //use for up to down
          crossAxisAlignment: CrossAxisAlignment.start, //use for left to right
          children: [
            Container(
              height: 150,
              width: 200,
              color: Colors.green,
              margin: EdgeInsets.only(bottom: 40), //use for control space
            ),
            Container(
              height: 150,
              width: 200,
              color: Colors.deepPurple,
            ),
            SizedBox(
              //Sizebox mean tea width but not design
              height: 40,
            ),
            Container(
              height: 150,
              width: 200,
              color: Colors.pink,
            ),
          ],
        ),
      ),
    );
  }
}
