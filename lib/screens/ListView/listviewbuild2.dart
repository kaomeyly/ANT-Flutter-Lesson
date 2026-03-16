import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/app_colors.dart';
import 'package:flutter_application_1/models/user_model.dart';
import 'package:flutter_application_1/screens/ListView/Datas/userDS.dart';

class Listviewbuild2 extends StatefulWidget {
  const Listviewbuild2({super.key});

  @override
  State<Listviewbuild2> createState() => _Listviewbuild2State();
}

class _Listviewbuild2State extends State<Listviewbuild2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'User Data',
        ),
        backgroundColor: AppColors.primaryColor,
      ),
      body: ListView.separated(
        itemCount: userDs.length,
        separatorBuilder: (context, index) {
          // return SizedBox(height: 10);
          return Divider();
        },
        itemBuilder: (context, index) {
          // var fullName =
          //     "${userDs[index]["firstName"]}  ${userDs[index]["lastName"]}";
          // var email = userDs[index]["email"];
          // var image = userDs[index]["image"];
          // var nationality = userDs[index]["nationality"];
          // var id = userDs[index]["id"];
          // var job = userDs[index]["job"];
          var userData = UserModel.formMap(userDs[index]);

          return Row(
            children: [
              Image.network(userData.image),
              SizedBox(width: 5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // SizedBox(height: 20),
                  // Text(
                  //   "ID : $id",
                  //   style: TextStyle(color: Colors.black, fontSize: 20),
                  // ),
                  // Text(
                  //   "Full Name : $fullName",
                  //   style: TextStyle(color: Colors.black, fontSize: 18),
                  // ),
                  // Text(
                  //   "Email : $email",
                  //   style: TextStyle(color: Colors.black, fontSize: 18),
                  // ),
                  // Text(
                  //   "Nationality : $nationality",
                  //   style: TextStyle(color: Colors.black, fontSize: 18),
                  // ),
                  // Text(
                  //   "Job : $job",
                  //   style: TextStyle(color: Colors.black, fontSize: 18),
                  // ),
                  Text(
                    "Full Name : ${userData.firstName} ${userData.lastName}",
                    style: TextStyle(
                        fontSize: 18, color: AppColors.primaryBackground),
                  ),
                  Text("Email : ${userData.email}"),
                  Text("Id : ${userData.id}"),
                  Text("Nationality : ${userData.nationality}"),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
