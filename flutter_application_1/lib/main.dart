import 'package:flutter/material.dart';
import 'home.dart';
import 'product.dart';
import 'developer.dart'; // <--- บรรทัดนี้สำคัญมาก!

void main() {
// ... {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Multi-Page App',
      theme: ThemeData(
        primarySwatch: Colors.blue, // เลือกสีหลักที่ชอบ
      ),
      // กำหนดเส้นทาง (Routes) สำหรับการนำทาง
      initialRoute: '/', // หน้าแรกเมื่อเปิดแอป
      routes: {
        '/': (context) =>  HomePage(), // Home
        '/products': (context) =>  ProductPage(), // Product
        '/developer': (context) => const DeveloperPage(), // Developer
      },
    );
  }
}