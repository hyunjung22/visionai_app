// main.dart 파일 예시
import 'package:flutter/material.dart';
import 'package:visionai_app/xray.dart'; // xray.dart 임포트 확인
import 'package:visionai_app/dimple.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:
      // const XrayList(),
      const DimpleList(),
    );
  }
}