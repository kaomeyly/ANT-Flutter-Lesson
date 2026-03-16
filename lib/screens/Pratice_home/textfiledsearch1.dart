import 'package:flutter/material.dart';

class Textfiledsearch1 extends StatefulWidget {
  const Textfiledsearch1({super.key});

  @override
  State<Textfiledsearch1> createState() => _Textfiledsearch1State();
}

class _Textfiledsearch1State extends State<Textfiledsearch1> {
  var textCtrl = TextEditingController();
  var searchImg = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          _buildHeader(
              text1: 'Image1', text2: 'Image2', image1: 'assets/image1.png')
        ],
      )),
    );
  }

  Widget _buildHeader(
      {required String text1, required String text2, required String image1}) {
    return Column(
      children: [
        TextField(
          controller: textCtrl,
          decoration: InputDecoration(hintText: 'enter image id..'),
        ),
        SizedBox(height: 20),
        Container(
          width: double.infinity,
          height: 250,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.grey,
          ),
          child: searchImg.isEmpty
              ? Icon(Icons.image)
              : Image.asset(
                  searchImg,
                  fit: BoxFit.cover,
                ),
        ),
        SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  Container(
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    width: double.infinity,
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.grey,
                    ),
                    child: Image.asset(
                      image1,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Text(text1),
                ],
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                children: [
                  Container(
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    width: double.infinity,
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.grey,
                    ),
                    child: Image.asset(
                      'assets/image2.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Text(text2),
                ],
              ),
            ),
          ],
        ),
        ElevatedButton(
            onPressed: () {
              setState(() {
                searchImg = ('assets/${textCtrl.text}.png');
              });
            },
            child: Text('Search'))
      ],
    );
  }
}
