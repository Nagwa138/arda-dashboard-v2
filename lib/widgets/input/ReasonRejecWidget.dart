import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// ويدجت لإدخال سبب الرفض (نص طويل)
class ReasonRejectInput extends StatelessWidget {
  const ReasonRejectInput({
    super.key,
    required this.controller,
    this.hint = 'Write your reason here',
    this.label = 'Reason Reject',
    this.maxLength,
    this.onChanged,
    this.validator,
    this.minLines = 4,
  });

  final TextEditingController controller;

  final String hint;
  final String label;

  final int? maxLength;

  final ValueChanged<String>? onChanged;

  final String? Function(String?)? validator;

  final int minLines;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.multiline,
      minLines: minLines,
      maxLines: null,
      style: TextStyle(color: Colors.black),
      maxLength: maxLength,
      inputFormatters: maxLength != null
          ? [LengthLimitingTextInputFormatter(maxLength)]
          : null,
      decoration: InputDecoration(
        hintText: hint,
        alignLabelWithHint: true,
        border: const OutlineInputBorder(),
      ),
      // textDirection: TextDirection.rtl, // مناسب للعربي
      onChanged: onChanged,
      validator: validator,
    );
  }
}
