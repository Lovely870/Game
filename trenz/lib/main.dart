import 'package:flutter/material.dart';

import 'modal/trenz_screen.dart';

void main() {
  return runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TrenzScreen(),
    );
  }
}

