// ignore_for_file: public_member_api_docs, sort_constructors_first
class UserModel {
  int id;
  String firstName;
  String lastName;
  String email;
  String image;
  String nationality;
  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.image,
    required this.nationality,
  });

  // UserModel({required this.id,required this.fristName,required this.lastName,required this.email});

  factory UserModel.formMap(Map<String, dynamic> userData) {
    return UserModel(
      id: userData["id"]!,
      firstName: userData["firstName"]!,
      lastName: userData["lastName"]!,
      email: userData["email"]!,
      image: userData["image"]!,
      nationality: userData["nationality"]!,
    );
  }
}
