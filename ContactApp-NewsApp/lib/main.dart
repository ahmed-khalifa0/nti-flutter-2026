import 'package:flutter/material.dart';
import 'package:section2/contact_app/contact_body.dart';
import 'package:section2/news_app/login_screen.dart';
import 'contact_app/contact_app_bar.dart';
import 'task/home.dart';

void main() {
  runApp( MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LoginScreen(),
  ));
}