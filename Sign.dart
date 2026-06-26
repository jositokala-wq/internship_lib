import 'package:first_flutter/utils.dart';
import 'package:flutter/material.dart';

import 'Signed.dart';


class Sign extends StatefulWidget {
 const Sign({super.key});

  @override
  State<Sign> createState() => _SignState();
}

class _SignState extends State<Sign> {
  final nameController = TextEditingController();

  final passController = TextEditingController();

  final validate = Validators();

  String? nameErrorText;

  String? passErrorText;

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(padding: EdgeInsets.only(bottom: 236),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 250,
              child: TextField(
                controller: nameController,
                decoration: InputDecoration(
                  errorText: nameErrorText,
                  labelText: 'Enter Full Name',
                ),
              ),
            ),
            SizedBox(height: 0),
            SizedBox(
              width: 250,
              child: TextField(
                controller: passController,
                obscureText: true,
                decoration: InputDecoration(
                  errorText: passErrorText,
                  labelText: 'Enter Password',
                ),
              ),
            ),
            SizedBox(height: 40),

            if(isLoading)
              CircularProgressIndicator(),
            SizedBox(height: 20),

            ElevatedButton(onPressed: () async {
              setState(() {
                isLoading = true;
              });
              await Future.delayed(Duration(seconds:3));
              setState(() {
                isLoading = false;

              });
              setState(() {
                nameErrorText = null;
                passErrorText = null;
              });
              bool isNameValid = validate.validate(nameController.text);
              bool isPassValid = validate.validate(passController.text);

              if (isNameValid && isPassValid) {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => Signed(name: nameController.text))
                );
              }
              else if(!validate.validate(nameController.text)){
                setState(() {
                  nameErrorText = 'please enter the full name';
                });
              }
              else {
                setState(() {
                  if (!isNameValid) {
                    passErrorText = 'please enter the correct password';
                  }
                });
              }
              if(!isPassValid){
                passErrorText = 'please enter the correct password';
              }
            },
              child: Text('Sign in'),
            )
          ],
        ),
      ),
    );
  }
}
