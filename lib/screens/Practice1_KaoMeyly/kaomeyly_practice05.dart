import 'package:flutter/material.dart';

class KaomeylyPractice05 extends StatefulWidget {
  const KaomeylyPractice05({super.key});

  @override
  State<KaomeylyPractice05> createState() => _KaomeylyPractice05State();
}

class _KaomeylyPractice05State extends State<KaomeylyPractice05> {
  var textCtrl = TextEditingController();
  String searchImg = "";

  List<String> id = ["img_01", "img_02", "img_03", "img_04"];
  List<String> images = [
    "assets/img_01.png",
    "assets/img_02.png",
    "assets/img_3.png",
    "assets/img_04.png",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(height: 15),
              _buildButton(),
              SizedBox(height: 5),
              _buildImage(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "SEARCH IMAGE APP",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
                Text("by flutter framework"),
              ],
            ),
          ],
        ),
        SizedBox(height: 10),
        Text(
          "DISPLAY IMAGE",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          "BY ID",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 10),
        Container(
          clipBehavior: Clip.antiAliasWithSaveLayer,
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(10),
              topRight: Radius.circular(25),
              topLeft: Radius.circular(10),
            ),
          ),
          child: Image.asset(
            searchImg,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'No IMAGE',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown),
                  ),
                  SizedBox(width: 10),
                  Icon(
                    Icons.image_outlined,
                    size: 40,
                    color: Colors.black,
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildButton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              flex: 4,
              child: TextField(
                controller: textCtrl,
                decoration: InputDecoration(
                  hintText: "Enter image ID ....",
                  prefixIcon: Icon(Icons.search_outlined),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.black, width: 4),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.black, width: 4),
                  ),
                ),
              ),
            ),
            SizedBox(width: 5),
            Expanded(
              flex: 2,
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      var searchID = textCtrl.text;
                      if (id.contains(searchID)) {
                        var index = id.indexOf(searchID);
                        searchImg = images[index];
                      } else {
                        searchImg = "";
                      }
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 9, 45, 11),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text("Search"),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Text(
          'Images',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        )
      ],
    );
  }

  Widget _buildImageItem(String image, String text) {
    bool isSelect = (searchImg == image);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 145,
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelect ? Colors.black : Colors.white,
              width: 4,
            ),
            borderRadius: BorderRadius.circular(10),
            color: Colors.grey,
            image: DecorationImage(
              image: AssetImage(image),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Text(text, style: TextStyle(fontSize: 18)),
      ],
    );
  }

  Widget _buildImage() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildImageItem("assets/img_01.png", "img_01")),
            SizedBox(width: 10),
            Expanded(child: _buildImageItem("assets/img_02.png", "img_02")),
          ],
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _buildImageItem("assets/img_3.png", "img_03")),
            SizedBox(width: 10),
            Expanded(child: _buildImageItem("assets/img_04.png", "img_04")),
          ],
        ),
      ],
    );
  }
}
