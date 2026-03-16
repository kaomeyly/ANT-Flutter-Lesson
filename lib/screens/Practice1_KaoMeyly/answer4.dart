import 'package:flutter/material.dart';

class Answer4 extends StatefulWidget {
  const Answer4({super.key});

  @override
  State<Answer4> createState() => _Answer4State();
}

class _Answer4State extends State<Answer4> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildTextFielditem(
              label: "Enter Name",
              hint: "Name",
              Icon: Icon(Icons.people_alt_outlined),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildTextFielditem({String? label, String? hint, Widget? Icon}) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: hint,
              labelText: label,
              prefixIcon: Icon,
              suffixIcon: Icon,
              
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Colors.deepOrangeAccent,
                  width: 3,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Colors.green,
                  width: 4,
                ),
              ),
            ),
          ),
          // SizedBox(height: 20),
          // TextField(
          //   obscureText: true,
          //   decoration: InputDecoration(
          //     labelText: "Password",
          //     hintText: "Enter Password ",
          //     prefixIcon: Icon(Icons.lock),
          //     suffixIcon: Icon(Icons.visibility),
          //     enabledBorder: OutlineInputBorder(
          //       borderRadius: BorderRadius.circular(10),
          //       borderSide: BorderSide(
          //         color: Colors.brown,
          //         width: 3,
          //       ),
          //     ),
          //     focusedBorder: OutlineInputBorder(
          //       borderRadius: BorderRadius.circular(10),
          //       borderSide: BorderSide(
          //         color: Colors.grey,
          //         width: 4,
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
