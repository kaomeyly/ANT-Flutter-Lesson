import 'package:flutter/material.dart';

class ButtonTwousewf extends StatefulWidget {
  const ButtonTwousewf({super.key});

  @override
  State<ButtonTwousewf> createState() => _ButtonTwousewfState();
}

class _ButtonTwousewfState extends State<ButtonTwousewf> {
  double size = 100;
  Color myColor = Colors.red;

  String myColorName = "Red";
  double sizeradio = 30;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildBox(),
            ),
            Expanded(
              child: _buildButtons(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBox() {
    return Center(
      child: Container(
        width: size,
        height: size,
        color: myColor,
      ),
    );
  }

  Widget _buildButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("Size : $size"),
        Row(
          children: [
            OutlinedButton(
              onPressed: () {
                setState(() {
                  size = 100;
                });
              },
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(
                  color: size == 100 ? Colors.black : Colors.grey,
                  width: 2,
                ),
              ),
              child: Text("100"),
            ),
            SizedBox(width: 10),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  size = 200;
                });
              },
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(
                  color: size == 200 ? Colors.black : Colors.grey,
                  width: 2,
                ),
              ),
              child: Text("200"),
            ),
            SizedBox(width: 10),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  size = 300;
                });
              },
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(
                  color: size == 300 ? Colors.black : Colors.grey,
                  width: 2,
                ),
              ),
              child: Text("300"),
            ),
            SizedBox(width: 10),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  size = 400;
                });
              },
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(
                  color: size == 400 ? Colors.black : Colors.grey,
                  width: 2,
                ),
              ),
              child: Text("400"),
            ),
          ],
        ),
        SizedBox(
          height: 20,
        ),
        Text("Color : $myColorName"),
        Row(
          children: [
            OutlinedButton(
              onPressed: () {
                setState(() {
                  myColor = Colors.red;
                  myColorName = "Red";
                });
              },
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(
                  color: myColor == Colors.red ? Colors.black : Colors.grey,
                  width: 2,
                ),
              ),
              child: Text(""),
            ),
            SizedBox(width: 10),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  myColor = Colors.blue;
                  myColorName = "Blue";
                });
              },
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(
                  color: myColor == Colors.blue ? Colors.black : Colors.grey,
                  width: 2,
                ),
              ),
              child: Text(""),
            ),
            SizedBox(width: 10),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  myColor = Colors.purple;
                  myColorName = "Purple";
                });
              },
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.purple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(
                  color: myColor == Colors.purple ? Colors.black : Colors.grey,
                  width: 2,
                ),
              ),
              child: Text(""),
            ),
            SizedBox(width: 10),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  myColor = Colors.orange;
                  myColorName = "Orange";
                });
              },
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.orange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(
                  color: myColor == Colors.orange ? Colors.black : Colors.grey,
                  width: 2,
                ),
              ),
              child: Text(""),
            ),
          ],
        ),
        SizedBox(height: 10),
        Text("Radio : $sizeradio"),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            OutlinedButton(
              onPressed: () {
                setState(() {
                  sizeradio = 20;
                });
              },
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(
                  color: size == 100 ? Colors.black : Colors.grey,
                  width: 2,
                ),
              ),
              child: Text("20"),
            ),
            // SizedBox(width: 10),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  sizeradio = 30;
                });
              },
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(
                  color: size == 200 ? Colors.black : Colors.grey,
                  width: 2,
                ),
              ),
              child: Text("30"),
            ),
            // SizedBox(width: 10),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  sizeradio = 40;
                });
              },
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(
                  color: size == 300 ? Colors.black : Colors.grey,
                  width: 2,
                ),
              ),
              child: Text("40"),
            ),
            // SizedBox(width: 10),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  sizeradio = 50;
                });
              },
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(
                  color: size == 400 ? Colors.black : Colors.grey,
                  width: 2,
                ),
              ),
              child: Text("50"),
            ),
            // SizedBox(width: 10),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  );
                });
              },
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(
                  // color: size == 400 ? Colors.black : Colors.grey,
                  width: 2,
                ),
              ),
              child: Text("Circle"),
            ),
          ],
        ),
      ]),
    );
  }
}
