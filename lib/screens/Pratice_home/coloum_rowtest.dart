import 'package:flutter/material.dart';

class ColoumRowtest extends StatelessWidget {
  const ColoumRowtest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              height: 40,
                              width: 100,
                              color: Colors.grey,
                            ),
                            Container(
                              height: 40,
                              width: 100,
                              color: Colors.brown,
                            ),
                          ],
                        ),
                        Spacer(),
                        Container(
                          height: 40,
                          width: 100,
                          color: Colors.grey,
                        ),
                        Container(
                          height: 40,
                          width: 100,
                          color: Colors.brown,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              height: 40,
                              width: 100,
                              color: Colors.grey,
                            ),
                            Container(
                              height: 40,
                              width: 100,
                              color: Colors.brown,
                            ),
                          ],
                        ),
                        Spacer(),
                        Container(
                          height: 40,
                          width: 100,
                          color: Colors.grey,
                        ),
                        Container(
                          height: 40,
                          width: 100,
                          color: Colors.brown,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
