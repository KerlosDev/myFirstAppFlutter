import 'package:flutter/material.dart';

class Buttons extends StatelessWidget {
final String text;

  const Buttons({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text);
  }
}