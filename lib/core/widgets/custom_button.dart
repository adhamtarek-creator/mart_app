import 'package:flutter/material.dart';
import 'package:mart_app/core/methods/nevigations.dart';
import 'package:mart_app/core/styles/AppColors.dart';
import 'package:mart_app/featues/auth/login.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.color, required this.text, this.onpressed});

  final Color color;
  final String text;
  final void Function()? onpressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        minimumSize: Size(double.infinity, 55),
      ),

      onPressed: onpressed,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: Colors.white,
        ),
      ),
    );
  }
}
