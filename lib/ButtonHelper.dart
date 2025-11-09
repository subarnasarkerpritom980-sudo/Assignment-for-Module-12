import 'package:flutter/material.dart';

class ButtonHelper extends StatelessWidget {
  final String text;
  final VoidCallback onpass;
  final Color? color;

  const ButtonHelper({
    super.key,
    required this.text,
    required this.onpass,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 20),
            backgroundColor: color ?? Colors.grey[300],
          ),
          onPressed: onpass,
          child: Text(
            text,
            style: const TextStyle(fontSize:28 , fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
