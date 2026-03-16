import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/user_model.dart';
import 'package:flutter_application_1/screens/ListView/Datas/userDS2.dart';

class PracticeDs extends StatefulWidget {
  const PracticeDs({super.key});

  @override
  State<PracticeDs> createState() => _PracticeDsState();
}

class _PracticeDsState extends State<PracticeDs> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Practice Data'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              SizedBox(
                height: 80,
                child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      var userData = UserModel.formMap(userDs2[index]);
                      return Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(40),
                            child: Image.network(
                              userData.image,
                              width: 50,
                              height: 50,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(userData.firstName),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 20);
                    },
                    itemCount: userDs2.length),
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Enter Name",
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(),
                    child: Text("Enter"),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text("Enter"),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text("Enter"),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true, // mean ney tha mena hight total
                itemCount: userDs2.length,
                separatorBuilder: (context, index) {
                  return Divider();
                },
                itemBuilder: (context, index) {
                  var userData = UserModel.formMap(userDs2[index]);
                  return Row(
                    children: [
                      Image.network(userData.image),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              'FullName ${userData.firstName} ${userData.lastName}'),
                          Text('Email ${userData.email}')
                        ],
                      )
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
