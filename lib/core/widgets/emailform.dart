import 'package:flutter/material.dart';
import 'package:mart_app/core/styles/AppColors.dart';

class Emailform extends StatefulWidget {
  const Emailform({
    super.key,
    required this.hinttext,
    this.validator,
    this.prefixIcon, this.fillColor, this.keyboardType =TextInputType.text
  });
  final String hinttext;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final Color? fillColor;
  final TextInputType keyboardType;
  @override
  State<Emailform> createState() => _EmailformState();
}

class _EmailformState extends State<Emailform> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType:widget.keyboardType ,
      decoration: InputDecoration(
     
        fillColor: widget.fillColor,
        hintText: widget.hinttext,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Appcolors.subcolor),
        ),
        focusedBorder: OutlineInputBorder(
          
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.red),
        ),
        prefixIcon: widget.prefixIcon,
      ),
      validator: widget.validator,
    );
  }
}
