import 'package:flutter/material.dart';

class RichtextEx extends StatelessWidget {
  const RichtextEx({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child:RichText(text:TextSpan(
          text: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Ut vel laoreet sapien. Quisque nec justo in purus pellentesque convallis nec vitae est.",
          style: TextStyle(
            color: Colors.purple,
            fontSize: 20,
          ),
          children: [
            TextSpan(
              text:'Maecenas volutpat sem ac enim laoreet, id euismod neque feugiat. Donec dictum accumsan aliquam.', 
              style: TextStyle(
                color: Colors.amber,
              ),
            ),
            TextSpan(
              text: 'Ut finibus enim quis neque aliquet rhoncus.',
              style: TextStyle(
                color: Colors.black,
              ),
            ),
          ],
        ),
        ), 
      ),
    );
  }
}