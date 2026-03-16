import 'package:flutter/material.dart';

class Caculator extends StatefulWidget {
  const Caculator({super.key});

  @override
  State<Caculator> createState() => _CaculatorState();
}

class _CaculatorState extends State<Caculator> {
  final List<String> _text = [
    "AC",
    "()",
    "%",
    "÷",
    "7",
    "8",
    "9",
    "x",
    "4",
    "5",
    "6",
    "-",
    "1",
    "2",
    "3",
    "+",
    "0",
    ".",
    "",
    "=",
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(child: _bulidDisplay()),
              SizedBox(height: 10),
              _buildGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bulidDisplay() {
    return Container(
      alignment: Alignment.bottomRight,
      child: Text(
        "0",
        style: TextStyle(
          fontSize: 60,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      shrinkWrap: true,
      itemCount: 20,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        crossAxisCount: 4,
      ),
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: index <= 2
                ? const Color.fromARGB(255, 128, 123, 123)
                : index % 4 == 3
                    ? const Color.fromARGB(255, 205, 188, 123)
                    : const Color.fromARGB(255, 192, 183, 183),
            // color: const Color.fromARGB(255, 204, 198, 198),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: index == 18
                ? Icon(Icons.backspace)
                : Text(
                    _text[index],
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        );
      },
    );
  }
}
