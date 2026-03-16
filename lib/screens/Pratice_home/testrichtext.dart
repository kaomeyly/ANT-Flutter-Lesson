import 'package:flutter/material.dart';

class Textpra extends StatelessWidget {
  const Textpra({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Image.asset(
            'image.png', // <-- your image name here
            width: 150,
            height: 150,
            fit: BoxFit.cover,
          ),
          RichText(
            text: TextSpan(
                text:
                    'Hello Meyly this is meyly.She is beautiful and  hard study',
                style: TextStyle(
                    color: Colors.deepPurple,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
                children: [
                  TextSpan(
                    text: 'and something she is cute to everyone.',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ]),
          ),
        ]),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.star),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
