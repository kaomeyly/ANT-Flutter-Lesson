import 'package:flutter/material.dart';

class ContainerEx extends StatelessWidget {
  const ContainerEx({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: 300,
          height: 300,
          alignment:
              Alignment.center, //use for kom oy kon del kong kom oy pin mom
          // padding: EdgeInsets.only(left: 20,right: 20),
          padding: EdgeInsets.symmetric(vertical: 30, horizontal: 30),
          margin: EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: Colors.purpleAccent,
            // borderRadius: BorderRadius.circular(30),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(50),
              bottomRight: Radius.circular(20),
              topRight: Radius.circular(10),
              bottomLeft: Radius.circular(20),
            ),
            // shape: BoxShape.circle,
            border: Border.all(
              color: Colors.red,
              width: 10,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.orangeAccent
                    .withValues(alpha: 0.9), //use for control color
                blurRadius: 100,
                spreadRadius: 10,
                offset: Offset(-10, 10),
              ),
            ],
            // gradient: LinearGradient(
            gradient: RadialGradient(
              colors: [
                Colors.blueGrey,
                Colors.purple,
                Colors.blue,
              ],
              // begin: Alignment.topCenter, //only for LinearGradient
              // end: Alignment.bottomRight,
              // stops: [0.5, 0.5, 1],
            ),
          ),
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.green[200],
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: NetworkImage(
                    "https://images.template.net/434925/Flower-Clipart-edit-online.png"),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
//image use ban 3
//- image : assets ph in project
//-image network save pi or link or
//-image flie : yk mk pi ph ke use
