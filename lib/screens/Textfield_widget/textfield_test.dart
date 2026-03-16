import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TextfieldTest extends StatefulWidget {
  const TextfieldTest({super.key});

  @override
  State<TextfieldTest> createState() => _TextfieldTestState();
}

class _TextfieldTestState extends State<TextfieldTest> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: TextField(
                obscureText: false,
                decoration: InputDecoration(
                  hintText: "បញ្ចូល​",
                  labelText: "Email",
                  hintStyle: GoogleFonts.preahvihear(
                    color: Colors.black.withValues(alpha: 0.5),
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Image.asset(
                      "assets/icons/iconemail.png",
                      width: 10,
                      height: 10,
                      fit: BoxFit.cover,
                    ),
                  ),
                  suffixIcon: Icon(Icons.visibility),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.deepOrange,
                      width: 5,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: true,
                  onChanged: (value) {},
                  activeColor: Colors.deepPurple,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
