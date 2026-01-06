import 'package:aser_dash_board/constant/color.dart';
import 'package:flutter/material.dart';

class refreshWidget extends StatelessWidget {
  const refreshWidget({
    super.key,
    required this.function,
  });
  final Function() function;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: function,
      icon: Icon(
        Icons.refresh,
        color: orange,
      ),
    );
  }
}
