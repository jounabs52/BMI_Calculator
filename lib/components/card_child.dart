import 'package:flutter/material.dart';
import '../constants.dart';

class CardChild extends StatelessWidget {
  const CardChild({
    super.key,
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 80,
        ),
        const SizedBox(height: 20),
        Text(
          label,
          style: kLabelTextStyle,
        ),
      ],
    );
  }
}