import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TextfileBtn extends StatefulWidget {
  const TextfileBtn({super.key});

  @override
  State<TextfileBtn> createState() => _TextfileBtnState();
}

class _TextfileBtnState extends State<TextfileBtn> {
  var textCtrl = TextEditingController();
  var textCtrl2 = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Image.asset("assets/cat1.jpg"),
                ),
                Column(
                  children: [
                    Text("hello"),
                    Text("hello"),
                  ],
                ),
              ],
            ),
            _buildB(),
            Spacer(),
            _buildA(),
          ],
        ),
      ),
    );
  }

  Widget _buildB() {
    return Column(
      children: [
        TextField(
          controller: textCtrl,
          obscureText: false,
          obscuringCharacter: "*",
          keyboardType: TextInputType.datetime,
          textCapitalization: TextCapitalization.characters,
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          decoration: InputDecoration(
            hintText: "Input Something",
            hintStyle: GoogleFonts.pragatiNarrow(
              fontSize: 20,
            ),
            prefixIcon: Icon(Icons.hail),
            suffixIcon: Icon(Icons.fork_right_outlined),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.pinkAccent,
                width: 3,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.orangeAccent,
                width: 3,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        TextField(
          controller: textCtrl2,
          obscureText: false,
          obscuringCharacter: "*",
          keyboardType: TextInputType.url,
          textCapitalization: TextCapitalization.words,
          onChanged: (value) {
            print("You're emter : $value");
          },
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          decoration: InputDecoration(
            hintText: "Input Something",
            hintStyle: GoogleFonts.pragatiNarrow(
              fontSize: 20,
            ),
            prefixIcon: Icon(Icons.hail),
            suffixIcon: Icon(Icons.fork_right_outlined),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.pinkAccent,
                width: 3,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.orangeAccent,
                width: 3,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        ElevatedButton(
            onPressed: () {
              print("Data in textfield: ${textCtrl.text}");
              print("Data in textfield: ${textCtrl2.text}");
            },
            child: Text("Submit")),
      ],
    );
  }

  Widget _buildA() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              flex: 3,
              child: SizedBox(
                height: 45,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    side: BorderSide(
                      color: Colors.grey,
                      width: 5,
                    ),
                  ),
                  child: Text(""),
                ),
              ),
            ),
            Expanded(
              child: SizedBox(
                height: 45,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    // backgroundColor: Colors.amber,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    side: BorderSide(
                      color: Colors.pinkAccent,
                      width: 4,
                    ),
                  ),
                  child: Text(""),
                ),
              ),
            ),
          ],
        ),
        Transform.scale(
          scale: 3,
          child: Checkbox(
            value: true,
            onChanged: (value) {},
            activeColor: Colors.black,
          ),
        ),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  side: BorderSide(color: Colors.black, width: 2),
                  // padding: EdgeInsets.symmetric(vertical: 12), // optional
                ),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center, // center icon + text
                  children: [
                    Icon(Icons.g_mobiledata,
                        size: 28, color: Colors.red), // Google icon
                    SizedBox(width: 8), // space between icon and text
                    Text(
                      "Google",
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 45,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    // backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                    side: BorderSide(color: Colors.purpleAccent, width: 4),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/icons/google.png",
                        width: 30,
                        height: 30,
                      ),
                      Text("Google"),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
