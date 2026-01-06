import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constant/color.dart';
import '../customText/customtext.dart';

class backButton extends StatelessWidget {
  const backButton({
    super.key,
    required this.onTap,
  });

  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(
            Icons.arrow_back_ios,
          ),
          CustomText(
            text: "Back",
            size: 25.sp,
            color: black,
            fontWeight: FontWeight.w600,
            alignment: Alignment.center,
          ),
        ],
      ),
    );
  }
}
