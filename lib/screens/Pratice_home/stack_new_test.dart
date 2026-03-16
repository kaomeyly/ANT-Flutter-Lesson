import 'package:flutter/material.dart';

class StackNewTest extends StatelessWidget {
  const StackNewTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 50),
          _buildCardStack(context),
        ],
      ),
    );
  }

  Widget _buildCardStack(BuildContext context) {
    return SizedBox(
      height: 300,
      width: MediaQuery.sizeOf(context).width,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            // bottom: 0,
            child: Container(
              width: MediaQuery.sizeOf(context).width,
              height: 250,
              decoration: BoxDecoration(
                color: Colors.deepOrange,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
            ),
          ),
          Positioned(
            top: 60,
            right: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  height: 30,
                  width: 100,
                  color: Colors.deepPurple,
                ),
                Container(
                  height: 30,
                  width: 100,
                  color: Colors.deepPurple,
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            bottom: 0,
            child: Row(
              children: [
                Container(
                  height: 150,
                  width: 150,
                  color: Colors.grey,
                ),
                Column(
                  children: [
                    Container(
                      height: 30,
                      width: 100,
                      color: Colors.green,
                    ),
                    Container(
                      height: 30,
                      width: 100,
                      color: Colors.green,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
