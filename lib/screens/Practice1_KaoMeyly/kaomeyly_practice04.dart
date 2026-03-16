import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class KaomeylyPractice04 extends StatefulWidget {
  const KaomeylyPractice04({super.key});

  @override
  State<KaomeylyPractice04> createState() => _KaomeylyPractice04State();
}

class _KaomeylyPractice04State extends State<KaomeylyPractice04> {
  var textCtrl = TextEditingController();
  var textCtrl2 = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              _buildProfile(),
              Spacer(),
              _buildBodytext(),
              Spacer(),
              _buildLast(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfile() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              clipBehavior: Clip.antiAliasWithSaveLayer,
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.brown,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset("assets/cat1.jpg"),
            ),
            SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "KHOR AV STORE",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "by mean pheakdey",
                  style: TextStyle(fontSize: 13),
                ),
                SizedBox(height: 10),
              ],
            ),
          ],
        ),
        Text(
          "SING IN OR CREATE",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          "AN ACCOUNT",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          "Help beginner developers and IT students master coding skills through gamified micro-challengs.",
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildBodytext() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: textCtrl,
          onChanged: (value) {
            print("This is email : $value");
          },
          decoration: InputDecoration(
            hintText: "Email address",
            hintStyle: GoogleFonts.spaceGrotesk(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            prefixIcon: Icon(Icons.email),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: const Color.fromARGB(209, 0, 0, 0),
                width: 3,
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.green,
                width: 3.5,
              ),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),
        SizedBox(height: 15),
        TextField(
          controller: textCtrl2,
          onChanged: (value) {
            print("This is Password : $value");
          },
          decoration: InputDecoration(
            hintText: "Password",
            hintStyle: GoogleFonts.spaceGrotesk(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            prefixIcon: Icon(Icons.lock),
            suffixIcon: Icon(Icons.visibility),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Color.fromARGB(209, 0, 0, 0),
                width: 3,
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.green,
                width: 3.5,
              ),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Transform.scale(
              scale: 1,
              child: Checkbox(
                value: true,
                onChanged: (value) {},
                activeColor: const Color.fromARGB(255, 19, 81, 21),
              ),
            ),
            Text(
              "Remember me?",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            Spacer(),
            Text(
              "Forgot Password?",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: SizedBox(
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    print("You're email: ${textCtrl.text}");
                    print("You're Password: ${textCtrl2.text}");
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 19, 81, 21),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(18),
                      )),
                  child: Text("CONTINUE"),
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: SizedBox(
                height: 45,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(18),
                      ),
                      side: BorderSide(
                        color: Color.fromARGB(255, 19, 81, 21),
                        width: 3,
                      )),
                  child: Text("AS GUEST"),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLast() {
    return Column(
      children: [
        Row(
          // crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 3,
              width: 125,
              color: Color.fromARGB(255, 19, 81, 21),
            ),
            Text(
              "or continue with",
              style: TextStyle(fontSize: 16),
            ),
            Container(
              height: 3,
              width: 125,
              color: Color.fromARGB(255, 19, 81, 21),
            ),
          ],
        ),
        SizedBox(height: 20),
        SizedBox(
          height: 50,
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black,
              textStyle: TextStyle(fontWeight: FontWeight.bold),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              side: BorderSide(
                color: Color.fromARGB(255, 19, 81, 21),
                width: 3,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/icons/google.png",
                  width: 30,
                  height: 30,
                ),
                SizedBox(width: 10),
                Text(
                  "Continue with Google",
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Don't have an account? ",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Sign Up",
              style: TextStyle(
                fontSize: 15,
                color: Color.fromARGB(255, 19, 81, 21),
                decoration: TextDecoration.underline,
              ),
            ),
          ],
        )
      ],
    );
  }
}
