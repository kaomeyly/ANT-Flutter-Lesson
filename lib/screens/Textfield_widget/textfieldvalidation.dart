import 'package:flutter/material.dart';

class Textfieldvalidation extends StatefulWidget {
  const Textfieldvalidation({super.key});

  @override
  State<Textfieldvalidation> createState() => _TextfieldvalidationState();
}

class _TextfieldvalidationState extends State<Textfieldvalidation> {
  var formKey = GlobalKey<FormState>();

  String? emailValidator(String? value) {
    if (value!.isEmpty) {
      return "Please enter email";
    } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return "Please enter a valid email address";
    }
    return null;
  }

  String? passwordValidator(String? value) {
    if (value!.isEmpty) {
      return "Please enter Password";
    } else if (value.length < 8) {
      return "Please enter a valid passwod";
    } else if (!RegExp(
            r'^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])(?=.*[!@#$%^&*()_+{}\[\]:;<>,.?~\\-])(.{8,})$')
        .hasMatch(value)) {
      return "Password valid";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildTextfield(
                hintText: "Enter Email",
                validator: emailValidator,
              ),
              SizedBox(height: 20),
              _buildTextfield(
                hintText: "Enter Password",
                validator: passwordValidator,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  formKey.currentState!.validate();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                  side: BorderSide(
                    color: Colors.grey,
                    width: 2,
                  ),
                ),
                child: Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextfield(
      {required String hintText, String? Function(String?)? validator}) {
    return TextFormField(
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        enabledBorder: OutlineInputBorder(),
        focusedBorder: OutlineInputBorder(),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: const Color.fromARGB(255, 121, 25, 19),
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.red,
          ),
        ),
      ),
    );
  }
}

//named parameter:
//? can be null : ex:{String ? hintText}
//default value: want default value ex :{bool isPass = false}
//required : must be enter ,ex:{required String hintText}
