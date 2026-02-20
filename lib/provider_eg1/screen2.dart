import 'package:flutter/material.dart';

class Screen2 extends StatelessWidget {
  final int counterValue;
  const Screen2({super.key, required this.counterValue});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: Text(counterValue.toString()),),
    );
  }
}