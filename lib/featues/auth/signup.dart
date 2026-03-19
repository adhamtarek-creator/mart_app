import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mart_app/core/constants/Appassets.dart';
import 'package:mart_app/core/methods/nevigations.dart';
import 'package:mart_app/core/styles/AppColors.dart';
import 'package:mart_app/core/styles/textstyles.dart';
import 'package:mart_app/core/widgets/custom_button.dart';
import 'package:mart_app/core/widgets/emailform.dart';
import 'package:mart_app/core/widgets/passwordform.dart';
import 'package:mart_app/featues/auth/auth_screen.dart';
import 'package:mart_app/featues/auth/login.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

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
                Text("Signup", style: Textstyles.title.copyWith(fontSize: 20)),
                SizedBox(height: 10),

                Text(
                  "Enter your credentials",
                  style: Textstyles.subtitle.copyWith(
                    color: Appcolors.subcolor,
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),
            Text("Name"),
            SizedBox(height: 5),
            Emailform(hinttext: "William Smith"),
            SizedBox(height: 15),

            Text("Email"),
            SizedBox(height: 5),
            Emailform(hinttext: "example@gmnail.com"),

            SizedBox(height: 15),
            Text("Password"),
            PasswordForm(),
            SizedBox(height: 5),

            SizedBox(height: 15),

            CustomButton(
              color: Appcolors.primarycolor,
              text: "Sign up",
              onpressed: () {
                push(context, AuthScreen());
              },
            ),
            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account?",
                  style: TextStyle(color: Colors.black, fontSize: 15),
                ),
                TextButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  onPressed: () {
                    pushto(context, Login());
                  },
                  child: Text(
                    "Login",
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
