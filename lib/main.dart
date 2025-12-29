import 'package:flutter/material.dart';
//import 'Login_screen.dart';
import 'HomePage.dart'; // تأكدي إن اسم الملف صحيح

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // title: 'Login Demo',

      // الصفحة الرئيسية
      home: const HomePage(),
    );
  }
}
