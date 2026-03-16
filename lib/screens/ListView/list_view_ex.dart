import 'package:flutter/material.dart';

class ListViewEx extends StatelessWidget {
  const ListViewEx({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          height: 200,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Container(
                width: 200,
                height: 200,
                color: Colors.amber,
              ),
              Container(
                width: 200,
                height: 200,
                color: Colors.red,
              ),
              Container(
                width: 200,
                height: 200,
                color: Colors.brown,
              ),
              Container(
                width: 200,
                height: 200,
                color: Colors.deepPurple,
              ),
              Container(
                width: 200,
                height: 200,
                color: Colors.deepOrangeAccent,
              ),
              Container(
                width: 200,
                height: 200,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
