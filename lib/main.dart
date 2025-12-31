//new

import 'package:flutter/material.dart';

import 'FirstSigninpage.dart';

void main() {
  runApp(SignInPage());//loads root widget
}
class SignInPage extends StatelessWidget {
  SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Firstpage(),

    );
  }
}
