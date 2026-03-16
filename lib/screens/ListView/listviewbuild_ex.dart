import 'package:flutter/material.dart';

class ListviewbuildEx extends StatefulWidget {
  const ListviewbuildEx({super.key});

  @override
  State<ListviewbuildEx> createState() => _ListviewbuildExState();
}

class _ListviewbuildExState extends State<ListviewbuildEx> {
  var listColors = [
    Colors.orange,
    Colors.pink,
    Colors.purple,
    Colors.yellow,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView.builder(
          itemCount: 10,
          itemBuilder: (context, index) {
            return Container(
              height: 100,
              color: listColors[index % 4],
            );
          },
        ),
      ),
    );
  }
}
