import 'package:flutter/material.dart';

class CustomEditTextField extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final void Function(String)? onChanged;
  final int? maxLines;
  final int? minLines;

  const CustomEditTextField({
    Key? key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.onChanged,
    this.maxLines = 1,
    this.minLines = 1,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: controller,
          onChanged: onChanged,
          maxLines: maxLines,
          minLines: maxLines,
          style: const TextStyle(color: Colors.black),
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            hintText: hintText,
          ),
        ),
      ],
    );
  }
}
