import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constant/color.dart';

class InfoRowItem extends StatelessWidget {
  final String labelText;
  final String iconPath;
  final String valueText;
  final double valueWidth;

  const InfoRowItem({
    Key? key,
    required this.labelText,
    required this.iconPath,
    required this.valueText,
    required this.valueWidth,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // العنوان فوق
        CustomText(
          text: labelText,
          size: 14.sp,
          color: black,
          fontWeight: FontWeight.bold,
          alignment: Alignment.centerLeft,
        ),
        SizedBox(height: 5.h),

        // القيمة مع الأيقونة تحت العنوان
        Row(
          children: [
            Image.asset(iconPath),
            SizedBox(width: 5.w),
            SizedBox(
              width: valueWidth,
              child: Text(
                valueText,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: black,
                  fontWeight: FontWeight.w400,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
