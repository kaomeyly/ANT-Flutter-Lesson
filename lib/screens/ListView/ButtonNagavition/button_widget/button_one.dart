import 'package:flutter/material.dart';

class ButtonOne extends StatelessWidget {
  const ButtonOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 60,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  print("Button is Clicked");
                },
                onLongPress: () {
                  print("Long Pressed");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purpleAccent,
                  foregroundColor: Colors.black,
                  elevation: 10, //use for samao
                  shadowColor: Colors.amber, //use for change colors samao
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(
                        10), //use for change button like box
                  ),
                  side: BorderSide(
                    color: Colors.grey,
                    width: 4,
                  ),
                ),
                child: Text(
                  "ElevatedButton",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            SizedBox(height: 60),
            SizedBox(
              height: 60,
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  elevation: 10,
                  shadowColor: Colors.brown,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
                  side: BorderSide(
                    color: Colors.grey,
                    width: 4,
                  ),
                ),
                child: Text(
                  "OutlinedButton",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(backgroundColor: Colors.amber),
              child: Text(
                'TextButton',
                style: TextStyle(
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.home),
            )
          ],
        ),
      ),
    );
  }
}

//transparent use don't show colors
