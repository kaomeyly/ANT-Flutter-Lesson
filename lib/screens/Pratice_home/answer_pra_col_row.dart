import 'package:flutter/material.dart';

class AnswerPraColRow extends StatelessWidget {
  const AnswerPraColRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            ///box 1 in profile
            Row(
              children: [
                Container(
                  height: 100,
                  width: 100,
                  color: Colors.brown,
                ),
                SizedBox(
                  width: 8,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 30,
                      width: 200,
                      color: Colors.grey,
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      height: 30,
                      width: 250,
                      color: Colors.lightGreen,
                    ),
                  ],
                ),
              ],
            ),
            //this use when we have space to contionous box 2
            Container(
              height: 4,
              color: Colors.grey,
              margin: EdgeInsets.symmetric(vertical: 8),
            ),
            Container(
              height: 200,
              color: Colors.deepPurpleAccent,
            ),
            SizedBox(
              height: 6,
            ),
            Container(
              height: 50,
              color: Colors.purple,
            ),
            Container(
              height: 2,
              color: Colors.grey,
              margin: EdgeInsets.symmetric(vertical: 8),
            ),
            SizedBox(
              height: 8,
            ),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        height: 110,
                        // width: 120,
                        color: Colors.blueGrey,
                      ),
                      SizedBox(
                        height: 4,
                      ),
                      Container(
                        height: 30,
                        // width: 120,
                        color: Colors.blueGrey,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 20,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        height: 110,
                        // width: 120,
                        color: Colors.blue,
                      ),
                      SizedBox(
                        height: 4,
                      ),
                      Container(
                        height: 30,
                        // width: 120,
                        color: Colors.blue,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 20,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        height: 110,
                        // width: 120,
                        color: Colors.orange,
                      ),
                      SizedBox(
                        height: 4,
                      ),
                      Container(
                        height: 30,
                        // width: 120,
                        color: Colors.orange,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Container(
              height: 4,
              color: Colors.grey,
              margin: EdgeInsets.symmetric(vertical: 8),
            ),
            Container(
              height: 150,
              color: Colors.red,
            ),
            Container(
              height: 4,
              color: Colors.grey,
              margin: EdgeInsets.symmetric(vertical: 8),
            ),
            Container(
              height: 100,
              color: Colors.amber,
            ),
            SizedBox(
              height: 8,
            ),
            Container(
              height: 40,
              color: Colors.pinkAccent,
            ),
            SizedBox(
              height: 8,
            ),
            Container(
              height: 200,
              color: Colors.black,
            )
          ],
        ),
      )),
    );
  }
}
