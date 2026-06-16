import 'package:cube/home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const CubeDemo());
}

class CubeDemo extends StatefulWidget {
  const CubeDemo({super.key});

  @override
  State<CubeDemo> createState() => _CubeDemoState();
}

class _CubeDemoState extends State<CubeDemo> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ThreeJS Demo - Cube',
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
