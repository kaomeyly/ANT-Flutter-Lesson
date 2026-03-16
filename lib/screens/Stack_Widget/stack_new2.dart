import 'package:flutter/material.dart';

class StackNew2 extends StatelessWidget {
  const StackNew2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _bulidHeader(context),
          _buildBody(context),
        ],
      ),
    );
  }

  Widget _bulidHeader(BuildContext context) {
    return Container(
      color: Colors.white,
      height: MediaQuery.sizeOf(context).height * 0.40,
      child: Stack(
        children: [
          Container(
            width: MediaQuery.sizeOf(context)
                .width, //use nv pel ot jek ke vea dak nv full
            height: (MediaQuery.sizeOf(context).height * 0.40) - 100,
            decoration: BoxDecoration(
              color: Colors.deepOrange,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(
                    "https://media.istockphoto.com/id/517188688/photo/mountain-landscape.jpg?s=612x612&w=0&k=20&c=A63koPKaCyIwQWOTFBRWXj_PwCrR4cEoOw2S9Q7yVl8="),
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    ),
                    Text(
                      'Profile',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Icon(
                      Icons.notifications,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 20,
            bottom: 10,
            child: Container(
              width: 150,
              height: 180,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRjpkpnBOvzBYjYiyJdStn2oBFXxXNi9RNRPw&s"),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return SizedBox(
      height: 400,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 0,
            child: Container(
              height: 300,
              width: MediaQuery.sizeOf(context).width,
              color: Colors.amber,
            ),
          ),
          Positioned(
            top: 200,
            child: Column(
              children: [
                Container(
                  height: 100,
                  width: 300,
                  color: Colors.brown,
                ),
                SizedBox(height: 10),
                Container(
                  height: 60,
                  width: 300,
                  color: Colors.lightBlue,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
//Stack use column need height
