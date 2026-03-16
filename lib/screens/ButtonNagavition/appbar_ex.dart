import 'package:flutter/material.dart';

class AppbarEx extends StatelessWidget {
  const AppbarEx({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        elevation: 10,
        shadowColor: Colors.black,
        title: Text(
          'App Bar',
          style: TextStyle(color: Colors.white),
        ),
        leading: Icon(
          Icons.menu,
          color: Colors.white,
        ),
        centerTitle: true, //if true is center false  left
        actions: [
          Icon(
            Icons.menu,
            color: Colors.white,
          ),
          SizedBox(width: 20),
          Icon(
            Icons.safety_check,
            color: Colors.white,
          ),
        ],
      ),
      body: Container(
        color: Colors.grey,
      ),
    );
  }
}
