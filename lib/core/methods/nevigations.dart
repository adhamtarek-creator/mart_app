import 'package:flutter/material.dart';

void pushto(BuildContext context , Widget newscreen){
   Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (context) => newscreen),
      );
}


void push(BuildContext context , Widget newscreen){
   Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (context) => newscreen),
      );
}
