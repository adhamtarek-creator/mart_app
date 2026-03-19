import 'package:flutter/material.dart';
import 'package:mart_app/core/styles/AppColors.dart';
import 'package:mart_app/core/widgets/custom_button.dart';
import 'package:mart_app/core/widgets/emailform.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(leading: Icon(Icons.arrow_back_ios)),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            SizedBox(height: 30),
            Text(
              "Enter your mobile number",
              style: TextStyle(
                fontFamily: "Poppins",
                color: Color(0xff37474F),
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "We need to verify you. We will send you a one time verification code. ",
              style: TextStyle(
                fontFamily: "Poppins",
                color: Color.fromARGB(62, 73, 34, 36),
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
            SizedBox(height: 40),
            Emailform(
              hinttext: "01xxxxxxxxxx",
              fillColor: Color.fromARGB(255, 77, 78, 79),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),

            CustomButton(color: Appcolors.primarycolor, text: "Next"),
          ],
        ),
      ),
    );
  }
}
