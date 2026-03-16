import 'package:flutter/material.dart';

class TextfieldSearch extends StatefulWidget {
  const TextfieldSearch({super.key});

  @override
  State<TextfieldSearch> createState() => _TextfieldSearchState();
}

class _TextfieldSearchState extends State<TextfieldSearch> {
  var textCtrl = TextEditingController();
  String searchImg = "";

  List<String> id = ["img_01", "img_02", "img_03"];
  List<String> name = ["Image 1", "Image 2", "Image 3"];
  List<String> filter = ["id", "name"];
  int index = 0;

  List<String> images = [
    "assets/img_01.png",
    "assets/image2.png",
    "assets/cat2.jpg",
  ];

  void searchbyFilter(List<String> filterType) {
    setState(() {
      var searchId = textCtrl.text;

      if (filterType.contains(searchId)) {
        var index = filterType.indexOf(searchId);

        searchImg = images[index];
      } else {
        searchImg = "";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 200,
              color: Colors.deepPurple,
              child: Image.asset(
                searchImg,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(child: Text('Image not found'));
                },
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: textCtrl,
                      decoration: InputDecoration(
                        hintText: "Search image ${filter[index]}...",
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              index = index == 0 ? 1 : 0;
                            });
                          },
                          icon: Icon(Icons.more_horiz),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(color: Colors.black, width: 4),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          searchbyFilter(index == 0 ? id : name);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.brown,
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
            ),
          ],
        ),
      ),
    );
  }
}
