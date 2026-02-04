import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mart_app/core/constants/Appassets.dart';
import 'package:mart_app/core/styles/AppColors.dart';
import 'package:mart_app/core/styles/textstyles.dart';
import 'package:mart_app/core/widgets/custom_button.dart';
import 'package:mart_app/core/widgets/emailform.dart';
import 'package:mart_app/core/widgets/passwordform.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Align(
              alignment: Alignment.center,
              child: SvgPicture.asset(Appassets.carroticon),
            ),
            SizedBox(height: 30),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Login", style: Textstyles.title.copyWith(fontSize: 20)),
                SizedBox(height: 10),

                Text(
                  "Enter your email and password",
                  style: Textstyles.subtitle.copyWith(
                    color: Appcolors.subcolor,
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),
            Text("Email"),
            SizedBox(height: 5),

            Emailform(),
            SizedBox(height: 15),
            Text("Password"),
            PasswordForm(),
            SizedBox(height: 5),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: Text(
                  "Forget password ?",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
            SizedBox(height: 15),

            CustomButton(
              color: Appcolors.primarycolor,
              text: "Log In",
              onpressed: () {},
            ),
            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account?",
                  style: TextStyle(color: Colors.black, fontSize: 15),
                ),
                TextButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  onPressed: () {},
                  child: Text(
                    "Signup",
                    style: TextStyle(
                      color: Appcolors.primarycolor,
                      fontSize: 15,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
