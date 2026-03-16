import 'package:flutter/material.dart';

class AnswerPraStack extends StatelessWidget {
  const AnswerPraStack({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildHeader(context),
          SizedBox(height: 10),
          _bulidMenuItem(),
          SizedBox(height: 20),
          _bulidBody(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.40,
      color: Colors.white,
      child: Stack(
        children: [
          Container(
            height: (MediaQuery.sizeOf(context).height * 0.40) - 70,
            width: MediaQuery.sizeOf(context).width,
            // color: Colors.grey,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
          ),
          Positioned(
            left: 20,
            bottom: 10,
            child: Row(
              children: [
                Container(
                  height: 150,
                  width: 100,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 20,
                      width: 100,
                      // color: Colors.brown,
                      decoration: BoxDecoration(
                        color: Colors.brown,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 20,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.brown,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    SizedBox(height: 30),
                    Container(
                      height: 20,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.brown,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _bulidMenuItem() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          Expanded(
            child: Container(
              width: 100,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          SizedBox(width: 5),
          Expanded(
            child: Container(
              width: 100,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          SizedBox(width: 5),
          Expanded(
            child: Container(
              width: 100,
              height: 40,
              // color: Colors.purple,
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bulidBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: SizedBox(
        height: 350, //mean 100+50 del jg oy vea tv ler
        width: MediaQuery.sizeOf(context).width,
        child: Stack(
          children: [
            Positioned(
              // bottom: 0,
              top: 40,
              child: Container(
                height: 300,
                width: MediaQuery.sizeOf(context).width - 20,
                // color: Colors.deepOrange,
                decoration: BoxDecoration(
                  color: Colors.deepOrange,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Positioned(
                    left: 20,
                    child: Container(
                      height: 180,
                      width: 150,
                      // color: Colors.grey,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    height: 20,
                    width: 180,
                    color: Colors.amberAccent,
                  ),
                  SizedBox(height: 10),
                  Container(
                    height: 20,
                    width: 180,
                    color: Colors.brown,
                  ),
                  SizedBox(height: 10),
                  Container(
                    height: 20,
                    width: 180,
                    color: Colors.green,
                  ),
                  SizedBox(height: 10),
                  Container(
                    height: 20,
                    width: 180,
                    color: Colors.pink,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
