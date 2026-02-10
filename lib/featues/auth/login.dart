import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mart_app/core/constants/Appassets.dart';
import 'package:mart_app/core/methods/nevigations.dart';
import 'package:mart_app/core/styles/AppColors.dart';
import 'package:mart_app/core/styles/textstyles.dart';
import 'package:mart_app/core/widgets/custom_button.dart';
import 'package:mart_app/core/widgets/emailform.dart';
import 'package:mart_app/core/widgets/passwordform.dart';
import 'package:mart_app/featues/auth/signup.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formkey,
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
                    Text(
                      "Login",
                      style: Textstyles.title.copyWith(fontSize: 20),
                    ),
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

                Emailform(
                  hinttext: "example@gmnail.com",
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Please enter your email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                Text("Password"),
                PasswordForm(
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Password can't be an empty value";
                    } else if (value.length < 6) {
                      return "Password must be atleast 6 charchters";
                    }
                    return null;
                  },
                ),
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
                  onpressed: () {
                    if (formkey.currentState!.validate()) {}
                  },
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
                      onPressed: () {
                        pushto(context, Signup());
                      },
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
        ),
      ),
    );
  }
}
