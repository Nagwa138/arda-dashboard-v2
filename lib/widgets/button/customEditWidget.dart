import 'package:aser_dash_board/constant/color.dart';
import 'package:flutter/material.dart';

class CustomEditWidget extends StatelessWidget {
  final VoidCallback onTap;

  const CustomEditWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        "Edit",
        style: TextStyle(
          color: orange,
          fontSize: 28,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
