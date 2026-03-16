import 'package:flutter/material.dart';

class GestureDecEx extends StatefulWidget {
  const GestureDecEx({super.key});

  @override
  State<GestureDecEx> createState() => _GestureDecExState();
}

class _GestureDecExState extends State<GestureDecEx> {
  List<String> images = [
    "assets/image2.png",
  ];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Text(
                "Select Images",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30),
              _buildDisplayImage(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDisplayImage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Display Image",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 10),
        Container(
          height: 300,
          clipBehavior: Clip.antiAliasWithSaveLayer,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(
              30,
            ),
          ),
          child: currentIndex == 0 || currentIndex == 1
              ? Image.asset(
                  fit: BoxFit.cover,
                  images[currentIndex],
                )
              : Center(
                  child: Icon(Icons.image),
                ),
        ),
      ],
    );
  }
}



// container : image provider
// circleAvatar : image provider
// image provider : AssetImage("path"), NetworkImage("url"), FileImage("path"),

// widget : Image.asset("path"), Image.network("url"), Image.file("path")
// suport extention for image : png, jpg, jpeg, gif, webp ...
// not support : svg


// app apk : 50mb