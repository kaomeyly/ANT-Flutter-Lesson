import 'package:flutter/material.dart';

class RowEx extends StatelessWidget {
  const RowEx({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: double.infinity,
        child: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              width: 60,
              height: 250,
              color: Colors.amber,
            ),
            Container(
              width: 60,
              height: 250,
              color: Colors.green,
            ),
            Container(
              width: 60,
              height: 250,
              color: Colors.brown,
            ),
          ],
        ),
      ),
    );
  }
}
