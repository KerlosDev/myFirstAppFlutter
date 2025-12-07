import 'package:flutter/material.dart';

class QustionBox extends StatefulWidget {
  final String text;
  final Color color;
  final VoidCallback onPressed;

  const QustionBox({
    super.key,
    required this.text,
    required this.onPressed,
    required this.color,
  });

  @override
  State<QustionBox> createState() => _QustionBoxState();
}

class _QustionBoxState extends State<QustionBox> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
      child: SizedBox(
        width: double.infinity,
        child: GestureDetector(
          onTap: widget.onPressed,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 80),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            decoration: BoxDecoration(
              color: widget.color,
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromARGB(255, 24, 42, 68),
                  offset: Offset(0, 9),
                ),
              ],
            ),
            transform: Matrix4.translationValues(0, 6, 0),
            child: Center(
              child: Text(
                widget.text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 35,
                  fontFamily: 'Quinia',
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
