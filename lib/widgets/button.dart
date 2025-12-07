import 'package:flutter/material.dart';

class Button extends StatefulWidget {
  final String text;
  final Color color;
  final VoidCallback onPressed;

  const Button({
    super.key,
    required this.text,
    required this.onPressed,
    required this.color,
  });

  @override
  State<Button> createState() => _ButtonState();
}

class _ButtonState extends State<Button> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
      child: SizedBox(
        width: double.infinity,
        child: GestureDetector(
          onTapDown: (_) => setState(() => _isPressed = true),
          onTapUp: (_) => setState(() => _isPressed = false),
          onTapCancel: () => setState(() => _isPressed = false),
          onTap: widget.onPressed,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 80),
            padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 15),
            decoration: BoxDecoration(
              color: widget.color,
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(12),
              boxShadow:
                  _isPressed
                      ? []
                      : const [
                        BoxShadow(
                          color: Color.fromARGB(255, 24, 42, 68),
                          offset: Offset(0, 9),
                        ),
                      ],
            ),
            transform: Matrix4.translationValues(0, _isPressed ? 6 : 0, 0),
            child: Center(
              child: Text(
                widget.text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 40,
                  fontFamily: 'Quinia',
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
