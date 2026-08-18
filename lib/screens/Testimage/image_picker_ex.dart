import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerEx extends StatefulWidget {
  const ImagePickerEx({super.key});

  @override
  State<ImagePickerEx> createState() => _ImagePickerExState();
}

class _ImagePickerExState extends State<ImagePickerEx> {
  String imagePath = "";
  void pickImage(ImageSource source) async {
    ImagePicker picker = ImagePicker();
    var pickerImage =
        await picker.pickImage(source: source); //use for open camera
    debugPrint("Image path = ${pickerImage!.path}");
    setState(() {
      imagePath = pickerImage.path;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 205,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.deepOrangeAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.file(
                File(imagePath),
                errorBuilder: (context, error, stackTrace) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'No Image',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(
                            Icons.image_outlined,
                            size: 30,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ],
                  );
                },
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                pickImage(ImageSource.camera);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown,
                foregroundColor: Colors.white,
              ),
              child: Text("Camera"),
            ),
            ElevatedButton(
              onPressed: () {
                pickImage(ImageSource.gallery);
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  )),
              child: Text('Gallery'),
            )
          ],
        ),
      ),
    );
  }
}
