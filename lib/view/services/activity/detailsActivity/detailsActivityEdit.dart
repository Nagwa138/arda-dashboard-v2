import 'package:aser_dash_board/constant/color.dart';
import 'package:aser_dash_board/logic/activity_cubit/activity_state.dart';
import 'package:aser_dash_board/logic/activity_cubit/activitycubit.dart';
import 'package:aser_dash_board/view/services/activity/insight/insightActivity.dart';
import 'package:aser_dash_board/widgets/button/backButton.dart';
import 'package:aser_dash_board/widgets/button/customButton.dart';
import 'package:aser_dash_board/widgets/button/customEditWidget.dart';

import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:aser_dash_board/widgets/formField/custom_edit_field.dart';
import 'package:aser_dash_board/widgets/input/ReasonRejecWidget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActivityDetailsEdit extends StatelessWidget {
  ActivityDetailsEdit({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ActivityCubit, ActivityState>(
      listener: (context, state) {
        if (state is UpdateActivitySuccessful) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.green,
              content: Text('Change Successful'),
              duration: Duration(seconds: 2),
            ),
          );
        } else if (state is UpdateActivityError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text(state.error),
              duration: Duration(seconds: 2),
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: state is UpdateActivityLoading
              ? Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 30),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            backButton(
                              onTap: () {
                                Navigator.pop(context);
                                ActivityCubit.get(context).loadOneActivity(
                                  ActivityCubit.get(context)
                                          .getOneActivityModel
                                          ?.data
                                          ?.id
                                          .toString() ??
                                      "N/A",
                                );
                              },
                            ),
                            CustomButton(
                                height: 40,
                                size: 20,
                                function: () {
                                  ActivityCubit.get(context).updateActivity();
                                },
                                text: "Update",
                                width: 100)
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                spacing: 25,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: "Details of activity",
                                    size: 20.sp,
                                    color: orange,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  CustomEditTextField(
                                    label: 'Activity Title',
                                    hintText: 'Enter activity title',
                                    controller: ActivityCubit.get(context)
                                        .nameAcvityController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Activity Description',
                                    hintText: 'Enter activity description',
                                    minLines: 3,
                                    maxLines: 8,
                                    controller: ActivityCubit.get(context)
                                        .descriptionAcvityController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Duration (in hours)',
                                    hintText: 'Enter duration in hours',
                                    controller: ActivityCubit.get(context)
                                        .durationInHoursController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Price per person',
                                    hintText: 'Enter price per person',
                                    controller: ActivityCubit.get(context)
                                        .pricPerPersonController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Activity Location Title',
                                    hintText: 'Enter activity location title',
                                    controller: ActivityCubit.get(context)
                                        .activityLocationController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Work Time',
                                    hintText: 'Enter work time',
                                    controller: ActivityCubit.get(context)
                                        .workTimeController,
                                  ),
                                  CustomEditTextField(
                                    label: 'What is included',
                                    hintText: 'Enter what is included',
                                    minLines: 3,
                                    maxLines: 8,
                                    controller: ActivityCubit.get(context)
                                        .whatsIncludedController,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 50.w,
                            ),
                            Expanded(
                              child: Column(
                                spacing: 25,
                                children: [
                                  CustomText(
                                    text: "Other Details",
                                    size: 20.sp,
                                    color: orange,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  CustomEditTextField(
                                    label: 'Provider Name',
                                    hintText: 'Enter provider name',
                                    controller: ActivityCubit.get(context)
                                        .providerNameController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Rules & Cancellation',
                                    hintText:
                                        'Enter rules and cancellation policy',
                                    minLines: 3,
                                    maxLines: 8,
                                    controller: ActivityCubit.get(context)
                                        .rulesAndCancellationPolicyController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Important Information',
                                    hintText: 'Enter important information',
                                    minLines: 3,
                                    maxLines: 8,
                                    controller: ActivityCubit.get(context)
                                        .importantInformationController,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 50.w,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
        );
      },
    );
  }
}
