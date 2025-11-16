import "package:flutter/material.dart";

class MyButton extends StatelessWidget {
  final String textButton;
  final Color? color;
  final VoidCallback onPressed;

  const MyButton({
    super.key,
    required this.textButton,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Material(
        elevation: 5,
        color: color,
        borderRadius: BorderRadius.circular(10),
        child: MaterialButton(
          onPressed: onPressed,
          height: 50,
          child: Text(textButton, style: const TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
