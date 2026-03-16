import 'package:flutter/material.dart';

class LayoutRowCol extends StatelessWidget {
  const LayoutRowCol({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              //Column ti1 of profile
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    color: Colors.purpleAccent,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Column(
                    children: [
                      Container(
                        height: 20,
                        width: 240,
                        color: Colors.purpleAccent,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        height: 20,
                        width: 240,
                        color: Colors.purpleAccent,
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                height: 3,
                color: Colors.grey,
                margin: EdgeInsets.symmetric(vertical: 8), //use for dok space
              ),
              //Column ti2
              Container(
                height: 200,
                color: Colors.orange,
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                height: 60,
                color: Colors.blueGrey,
              ),

              //Column ti3
              Container(
                height: 3,
                color: Colors.grey,
                margin: EdgeInsets.symmetric(vertical: 8),
              ),
              //big3
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          //we use expanded use lern contain
                          // width: 100,
                          height: 80,
                          color: Colors.black,
                        ),
                        SizedBox(
                          height: 4,
                        ),
                        Container(
                          //we use expanded use lern contain
                          // width: 100,
                          height: 20,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          // width: 100,
                          height: 80,
                          color: Colors.pink,
                        ),
                        SizedBox(
                          height: 4,
                        ),
                        Container(
                          // width: 100,
                          height: 20,
                          color: Colors.pink,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          // width: 100,
                          height: 80,
                          color: Colors.green,
                        ),
                        SizedBox(
                          height: 4,
                        ),
                        Container(
                          // width: 100,
                          height: 20,
                          color: Colors.green,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              //column ti4
              Container(
                height: 3,
                color: Colors.grey,
                margin: EdgeInsets.symmetric(vertical: 8), //use for dok space
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 150,
                      // width: 200,
                      color: Colors.amber,
                    ),
                  ),
                ],
              ),
              //column ti5
              Container(
                height: 3,
                color: Colors.grey,
                margin: EdgeInsets.symmetric(vertical: 8), //use for dok space
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 130,
                      // width: 200,
                      color: Colors.amber,
                    ),
                  ),
                ],
              ),
              //column ti5
              Container(
                height: 3,
                color: Colors.grey,
                margin: EdgeInsets.symmetric(vertical: 8), //use for dok space
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      // width: 30,
                      height: 80,
                      color: Colors.red,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
