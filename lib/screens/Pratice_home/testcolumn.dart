import 'package:flutter/material.dart';

class TestColumn extends StatelessWidget {
  const TestColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              height: 100,
              width: 50,
              color: Colors.green,
              // margin: EdgeInsets.only(bottom: 40),
            ),
            Container(
              height: 100,
              width: 50,
              color: Colors.pinkAccent,
            ),
          ],
        ), 
      ),
    );
  }
}
