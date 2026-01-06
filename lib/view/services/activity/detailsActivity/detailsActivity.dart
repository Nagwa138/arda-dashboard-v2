import 'package:aser_dash_board/constant/color.dart';
import 'package:aser_dash_board/logic/activity_cubit/activity_state.dart';
import 'package:aser_dash_board/logic/activity_cubit/activitycubit.dart';
import 'package:aser_dash_board/view/services/activity/detailsActivity/detailsActivityEdit.dart';
import 'package:aser_dash_board/view/services/activity/insight/insightActivity.dart';
import 'package:aser_dash_board/widgets/button/backButton.dart';

import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:aser_dash_board/widgets/input/ReasonRejecWidget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../widgets/button/customEditWidget.dart';

class ActivityDetails extends StatelessWidget {
  ActivityDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ActivityCubit, ActivityState>(
      listener: (context, state) {
        if (state is ActiveSuccessful) {
          ActivityCubit.get(context).getOneActivityMethod(
              ActivityCubit.get(context)
                  .getOneActivityModel!
                  .data!
                  .id
                  .toString());
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.green,
              content: Text('Change Successful'),
              duration: Duration(seconds: 2),
            ),
          );
        } else if (state is ActiveError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text(state.error),
              duration: Duration(seconds: 2),
            ),
          );
        } else if (state is DeleteActivitySuccessful) {
          ActivityCubit.get(context)..getAllActivity(skip: 0, take: 10);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.green,
              content: Text('delete Successful'),
              duration: Duration(seconds: 2),
            ),
          );
        } else if (state is DeleteActivityError) {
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
          body: state is GetOneActivityLoading ||
                  state is DeleteActivityLoading ||
                  state is ActiveLoading
              ? Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 25.h, horizontal: 30.w),
                              child: backButton(onTap: () {
                                Navigator.pop(context);
                                ActivityCubit.get(context).change = 0;
                                ActivityCubit.get(context)
                                    .getAllActivity(skip: 0, take: 10);
                                ActivityCubit.get(context)
                                    .reasonRejectController
                                    .clear();
                              })),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 60, vertical: 25),
                            child: CustomEditWidget(onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => BlocProvider.value(
                                    value: ActivityCubit.get(context),
                                    child: ActivityDetailsEdit(),
                                  ),
                                ),
                              );
                              ActivityCubit.get(context)
                                  .fillControllersFromApiToEdit();
                            }),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30.w),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                ActivityCubit.get(context).toggle(0);
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BlocProvider.value(
                                      value: ActivityCubit.get(context),
                                      child: ActivityDetailsEdit(),
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                width: 167.w,
                                height: 50.h,
                                color: ActivityCubit.get(context).change == 0
                                    ? orange
                                    : white,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Image.asset(
                                        "assets/images/home/services.png",
                                        color:
                                            ActivityCubit.get(context).change ==
                                                    0
                                                ? white
                                                : black),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    CustomText(
                                      text: "Service",
                                      size: 14.sp,
                                      color:
                                          ActivityCubit.get(context).change == 0
                                              ? white
                                              : black,
                                      fontWeight: FontWeight.w600,
                                      alignment: Alignment.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                ActivityCubit.get(context).toggle(2);

                                ActivityCubit.get(context)
                                    .getProfitsInsightActivity(
                                        ActivityCubit.get(context)
                                            .getActivityModel!
                                            .data!
                                            .activities[0]
                                            .id
                                            .toString());
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BlocProvider.value(
                                      value: ActivityCubit.get(context),
                                      child: InsightsActivityPage(),
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                width: 167.w,
                                height: 50.h,
                                color: ActivityCubit.get(context).change == 2
                                    ? orange
                                    : white,
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Image.asset(
                                      "assets/images/home/chart.png",
                                      color:
                                          ActivityCubit.get(context).change == 2
                                              ? white
                                              : black,
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    CustomText(
                                      text: "Insights",
                                      size: 14.sp,
                                      color:
                                          ActivityCubit.get(context).change == 2
                                              ? white
                                              : black,
                                      fontWeight: FontWeight.w600,
                                      alignment: Alignment.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 60.w,
                          ),
                          Expanded(
                            flex: 3,
                            child: Container(
                              height: 1000,
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 30.w, vertical: 10.h),
                              decoration: BoxDecoration(
                                color: white,
                                borderRadius:
                                    BorderRadiusDirectional.circular(20.r),
                              ),
                              child: SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: "Service Details",
                                      size: 20.sp,
                                      color: black,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    SizedBox(height: 30.h),

                                    /// Image
                                    GestureDetector(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (contextm) => AlertDialog(
                                            content: Image.network(
                                              ActivityCubit.get(context)
                                                  .getOneActivityModel!
                                                  .data!
                                                  .image
                                                  .toString(),
                                              fit: BoxFit.cover,
                                            ),
                                            actions: <Widget>[
                                              TextButton(
                                                child: Text("Close"),
                                                onPressed: () {
                                                  Navigator.of(context).pop();
                                                },
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(15.r),
                                        child: Image.network(
                                          ActivityCubit.get(context)
                                              .getOneActivityModel!
                                              .data!
                                              .image
                                              .toString(),
                                          height: 200.h,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 20.h),

                                    /// Duration
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        CustomText(
                                            text: " :Duration",
                                            size: 14.sp,
                                            color: text,
                                            fontWeight: FontWeight.bold),
                                        SizedBox(width: 5.w),
                                        CustomText(
                                            text:
                                                "${ActivityCubit.get(context).getOneActivityModel!.data!.durationInHours}",
                                            size: 14.sp,
                                            color: orange,
                                            fontWeight: FontWeight.w700),
                                        SizedBox(width: 2.w),
                                        CustomText(
                                            text: "hours",
                                            size: 14.sp,
                                            color: orange,
                                            fontWeight: FontWeight.w500),
                                      ],
                                    ),
                                    SizedBox(height: 10.h),

                                    /// Price
                                    Row(
                                      children: [
                                        CustomText(
                                            text: " :Price Per Person",
                                            size: 14.sp,
                                            color: text,
                                            fontWeight: FontWeight.bold),
                                        SizedBox(width: 5.w),
                                        CustomText(
                                            text:
                                                "${ActivityCubit.get(context).getOneActivityModel!.data!.pricePerPerson}",
                                            size: 14.sp,
                                            color: orange,
                                            fontWeight: FontWeight.w700),
                                        SizedBox(width: 2.w),
                                        CustomText(
                                            text: "EGP",
                                            size: 14.sp,
                                            color: orange,
                                            fontWeight: FontWeight.w500),
                                      ],
                                    ),
                                    SizedBox(height: 10.h),

                                    /// Location
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                            text: " :Location",
                                            size: 14.sp,
                                            color: text,
                                            fontWeight: FontWeight.bold),
                                        Expanded(
                                          child: CustomText(
                                            text:
                                                "${ActivityCubit.get(context).getOneActivityModel!.data!.activityLocation}",
                                            size: 14.sp,
                                            color: orange,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10.h),

                                    /// Provider
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                            text: " :Provider",
                                            size: 14.sp,
                                            color: text,
                                            fontWeight: FontWeight.bold),
                                        SizedBox(width: 5.w),
                                        Expanded(
                                          child: CustomText(
                                            text:
                                                "${ActivityCubit.get(context).getOneActivityModel!.data!.providerName}",
                                            size: 14.sp,
                                            color: orange,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10.h),

                                    /// Work Times
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          text: " :Work Times",
                                          size: 14.sp,
                                          color: text,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        SizedBox(width: 5.w),
                                        Expanded(
                                          child: CustomText(
                                            text:
                                                "${ActivityCubit.get(context).getOneActivityModel!.data!.workTimes}",
                                            size: 14.sp,
                                            color: orange,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10.h),

                                    /// What's Included
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          text: " :What's Included",
                                          size: 14.sp,
                                          color: text,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        SizedBox(width: 5.w),
                                        Expanded(
                                          child: CustomText(
                                            text:
                                                "${ActivityCubit.get(context).getOneActivityModel!.data!.whatsIncluded}",
                                            size: 14.sp,
                                            color: orange,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),

                                    SizedBox(height: 20.h),

                                    /// Name & Company
                                    CustomText(
                                        text: ActivityCubit.get(context)
                                            .getOneActivityModel!
                                            .data!
                                            .name
                                            .toString(),
                                        size: 16.sp,
                                        color: text,
                                        fontWeight: FontWeight.w600),
                                    CustomText(
                                        text: ActivityCubit.get(context)
                                            .getOneActivityModel!
                                            .data!
                                            .companyDetails!
                                            .title
                                            .toString(),
                                        size: 16.sp,
                                        color: orange,
                                        fontWeight: FontWeight.w500),

                                    SizedBox(height: 20.h),

                                    /// About
                                    CustomText(
                                        text: "About",
                                        size: 16.sp,
                                        color: text,
                                        fontWeight: FontWeight.w600),
                                    SizedBox(height: 20.h),
                                    Text(
                                      ActivityCubit.get(context)
                                          .getOneActivityModel!
                                          .data!
                                          .description
                                          .toString(),
                                      style: TextStyle(
                                          fontSize: 14.sp,
                                          color: black,
                                          fontWeight: FontWeight.w400),
                                    ),
                                    SizedBox(height: 20.h),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          text: "Rules & Cancellation Policy",
                                          size: 14.sp,
                                          color: text,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        SizedBox(height: 5.h),
                                        CustomText(
                                          text: ActivityCubit.get(context)
                                                  .getOneActivityModel
                                                  ?.data
                                                  ?.rulesAndCancellationPolicy
                                                  ?.toString() ??
                                              "N/A",
                                          size: 14.sp,
                                          color: text,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 20.h),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          text: "Important Information",
                                          size: 14.sp,
                                          color: text,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        SizedBox(height: 5.h),
                                        CustomText(
                                          text: ActivityCubit.get(context)
                                                  .getOneActivityModel
                                                  ?.data
                                                  ?.importantInformation
                                                  ?.toString() ??
                                              "N/A",
                                          size: 14.sp,
                                          color: text,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Expanded(
                            flex: 2,
                            child: Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: white,
                                      borderRadius:
                                          BorderRadiusDirectional.circular(
                                              20.r)),
                                  child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 10.h),
                                    child: Column(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            showDialog(
                                              context: context,
                                              builder: (contextm) =>
                                                  AlertDialog(
                                                content: Container(
                                                  child: Image.network(
                                                    ActivityCubit.get(context)
                                                        .getOneActivityModel!
                                                        .data!
                                                        .companyDetails!
                                                        .image
                                                        .toString(),
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                                actions: <Widget>[
                                                  TextButton(
                                                    child: Text("Close"),
                                                    onPressed: () {
                                                      Navigator.of(context)
                                                          .pop(); // Close the dialog
                                                    },
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                          child: CircleAvatar(
                                            backgroundImage: NetworkImage(
                                                ActivityCubit.get(context)
                                                    .getOneActivityModel!
                                                    .data!
                                                    .companyDetails!
                                                    .image
                                                    .toString()),
                                          ),
                                        ),
                                        CustomText(
                                          text: ActivityCubit.get(context)
                                              .getOneActivityModel!
                                              .data!
                                              .companyDetails!
                                              .title
                                              .toString(),
                                          size: 20.sp,
                                          color: black,
                                          fontWeight: FontWeight.w600,
                                          textDecoration:
                                              TextDecoration.underline,
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                                "assets/images/home/profile.png"),
                                            SizedBox(
                                              width: 10.w,
                                            ),
                                            CustomText(
                                              text: ActivityCubit.get(context)
                                                  .getOneActivityModel!
                                                  .data!
                                                  .companyDetails!
                                                  .owner
                                                  .toString(),
                                              size: 14.sp,
                                              color: black,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            SizedBox(
                                              width: 5.w,
                                            ),
                                            CustomText(
                                              text: "(Owner)",
                                              size: 14.sp,
                                              color: darkGrey,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          width: 5.w,
                                        ),
                                        CustomText(
                                          text: ActivityCubit.get(context)
                                                  .getOneActivityModel
                                                  ?.data
                                                  ?.progressStatus
                                                  .toString() ??
                                              "Loading...",
                                          size: 14.sp,
                                          color: ActivityCubit.get(context)
                                                      .getOneActivityModel
                                                      ?.data
                                                      ?.progressStatus ==
                                                  "Accepted"
                                              ? Colors.green
                                              : Colors.red,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        SizedBox(
                                          height: 5.h,
                                        ),
                                        Visibility(
                                          visible: ActivityCubit.get(context)
                                                  .getOneActivityModel
                                                  ?.data
                                                  ?.progressStatus !=
                                              "Accepted",
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              CustomText(
                                                text: " : Reason  ",
                                                size: 14.sp,
                                                color: black,
                                                fontWeight: FontWeight.w700,
                                              ),
                                              SizedBox(
                                                width: 5.w,
                                              ),
                                              CustomText(
                                                text: ActivityCubit.get(context)
                                                        .getOneActivityModel
                                                        ?.data
                                                        ?.rejectionReason
                                                        .toString() ??
                                                    "Loading...",
                                                size: 14.sp,
                                                color: Colors.red,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        stateWidget(
                                          activityCubit:
                                              ActivityCubit.get(context),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10.w),
                                          child: CustomText(
                                            text: "Contact Details",
                                            size: 20.sp,
                                            color: black,
                                            fontWeight: FontWeight.w600,
                                            alignment: Alignment.centerLeft,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10.w),
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                  "assets/images/home/address.png"),
                                              CustomText(
                                                  text:
                                                      ActivityCubit.get(context)
                                                          .getOneActivityModel!
                                                          .data!
                                                          .companyDetails!
                                                          .address
                                                          .toString(),
                                                  size: 16.sp,
                                                  color: black,
                                                  fontWeight: FontWeight.w400)
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 40.w),
                                          child: CustomText(
                                            text: ActivityCubit.get(context)
                                                .getOneActivityModel!
                                                .data!
                                                .companyDetails!
                                                .addressLink
                                                .toString(),
                                            size: 16.sp,
                                            color: orange,
                                            fontWeight: FontWeight.w400,
                                            alignment: Alignment.centerLeft,
                                            textDecoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10.w),
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                  "assets/images/home/phon.png"),
                                              CustomText(
                                                  text:
                                                      ActivityCubit.get(context)
                                                          .getOneActivityModel!
                                                          .data!
                                                          .companyDetails!
                                                          .phone
                                                          .toString(),
                                                  size: 16.sp,
                                                  color: black,
                                                  fontWeight: FontWeight.w400)
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10.w),
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                  "assets/images/home/location.png"),
                                              CustomText(
                                                text: ActivityCubit.get(context)
                                                    .getOneActivityModel!
                                                    .data!
                                                    .companyDetails!
                                                    .website
                                                    .toString(),
                                                size: 16.sp,
                                                color: orange,
                                                fontWeight: FontWeight.w400,
                                                textDecoration:
                                                    TextDecoration.underline,
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),
                                state is GetReviewLoading
                                    ? const Center(
                                        child: CircularProgressIndicator())
                                    : Container(
                                        decoration: BoxDecoration(
                                            color: white,
                                            borderRadius:
                                                BorderRadiusDirectional
                                                    .circular(20.r)),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 10.h, horizontal: 10.w),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CustomText(
                                                  text: "Service Reviews",
                                                  size: 20.sp,
                                                  color: black,
                                                  fontWeight: FontWeight.w600),
                                              SizedBox(
                                                height: 20.h,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  CustomText(
                                                    text: "Overall Rating",
                                                    size: 16.sp,
                                                    color: Color.fromRGBO(
                                                        53, 71, 100, 1),
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                  SizedBox(
                                                    width: 30.w,
                                                  ),
                                                  CustomText(
                                                    text: "Recommend",
                                                    size: 16.sp,
                                                    color: Color.fromRGBO(
                                                        53, 71, 100, 1),
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 20.h,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  CustomText(
                                                    text: ActivityCubit.get(
                                                            context)
                                                        .getReviewModel!
                                                        .data!
                                                        .totalRate
                                                        .toString(),
                                                    size: 24.sp,
                                                    color: black,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                  SizedBox(
                                                    width: 85.w,
                                                  ),
                                                  CustomText(
                                                    text: ActivityCubit.get(
                                                            context)
                                                        .getReviewModel!
                                                        .data!
                                                        .recomendPercent
                                                        .toString(),
                                                    size: 24.sp,
                                                    color: black,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 20.h,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  CustomText(
                                                    text: ActivityCubit.get(
                                                            context)
                                                        .getReviewModel!
                                                        .data!
                                                        .reviewrsCount
                                                        .toString(),
                                                    size: 14.sp,
                                                    color: black,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                  SizedBox(
                                                    width: 2.w,
                                                  ),
                                                  CustomText(
                                                    text: "Reviews",
                                                    size: 14.sp,
                                                    color: black,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 20.h,
                                              ),
                                              Container(
                                                decoration:
                                                    BoxDecoration(color: white),
                                                child: SizedBox(
                                                  height: 400.h,
                                                  child: ListView.builder(
                                                      itemCount:
                                                          ActivityCubit.get(
                                                                  context)
                                                              .getReviewModel!
                                                              .data!
                                                              .usersReviews
                                                              .length,
                                                      itemBuilder:
                                                          (context, index) =>
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .only(
                                                                        top:
                                                                            5.h,
                                                                        right: 20
                                                                            .w,
                                                                        left: 20
                                                                            .w),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    ListTile(
                                                                      contentPadding:
                                                                          EdgeInsets
                                                                              .zero,
                                                                      leading:
                                                                          const CircleAvatar(
                                                                        backgroundImage:
                                                                            AssetImage("assets/images/home/profile.png"),
                                                                      ),
                                                                      title:
                                                                          Text(
                                                                        ActivityCubit.get(context)
                                                                            .getReviewModel!
                                                                            .data!
                                                                            .usersReviews[index]
                                                                            .userName
                                                                            .toString(),
                                                                        style: TextStyle(
                                                                            fontWeight: FontWeight
                                                                                .w700,
                                                                            color: const Color.fromRGBO(
                                                                                17,
                                                                                17,
                                                                                17,
                                                                                1),
                                                                            fontSize:
                                                                                14.sp),
                                                                      ),
                                                                      subtitle:
                                                                          Text(
                                                                        ActivityCubit.get(context)
                                                                            .getReviewModel!
                                                                            .data!
                                                                            .usersReviews[index]
                                                                            .time
                                                                            .toString(),
                                                                        style: TextStyle(
                                                                            fontWeight: FontWeight
                                                                                .w700,
                                                                            color: const Color.fromRGBO(
                                                                                126,
                                                                                126,
                                                                                126,
                                                                                1),
                                                                            fontSize:
                                                                                12.sp),
                                                                      ),
                                                                      trailing:
                                                                          SizedBox(
                                                                        width:
                                                                            100.w,
                                                                        child:
                                                                            Row(
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.end,
                                                                          children:
                                                                              List.generate(
                                                                            ActivityCubit.get(context).getReviewModel!.data!.usersReviews[index].rate!.toInt(),
                                                                            (index) =>
                                                                                Icon(
                                                                              Icons.star_rounded,
                                                                              color: orange,
                                                                              size: 20.r,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      ActivityCubit.get(
                                                                              context)
                                                                          .getReviewModel!
                                                                          .data!
                                                                          .usersReviews[
                                                                              index]
                                                                          .comment
                                                                          .toString(),
                                                                      // "Services.contentComment".tr(),
                                                                      style: TextStyle(
                                                                          fontWeight: FontWeight
                                                                              .w400,
                                                                          color: const Color
                                                                              .fromRGBO(
                                                                              97,
                                                                              97,
                                                                              97,
                                                                              1),
                                                                          fontSize:
                                                                              14.sp),
                                                                    ),
                                                                  ],
                                                                ),
                                                              )),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      )
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 60.w,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
        );
      },
    );
  }
}

class stateWidget extends StatelessWidget {
  const stateWidget({
    super.key,
    required this.activityCubit,
  });

  final ActivityCubit activityCubit;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        activityCubit.getOneActivityModel?.data?.progressStatus == "Rejected" ||
                activityCubit.getOneActivityModel?.data?.progressStatus ==
                    "InProgress"
            ? SizedBox.shrink()
            : Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (activityCubit.reasonRejectController.text
                          .trim()
                          .isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                                  Text("Please enter the rejection reason")),
                        );
                        return;
                      }

                      activityCubit.deleteActivity(
                        activityCubit.getOneActivityModel?.data?.id ??
                            "Loading...",
                      );
                    },
                    child: Container(
                      width: 120.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadiusDirectional.circular(10.r),
                        border: Border.all(color: darkGrey),
                      ),
                      child: CustomText(
                        text: "Reject",
                        size: 16.sp,
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                        alignment: Alignment.center,
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  SizedBox(
                    width: 300.w,
                    child: ReasonRejectInput(
                      controller: activityCubit.reasonRejectController,
                      onChanged: (value) {
                        activityCubit.reasonReject = value;
                      },
                    ),
                  ),
                ],
              ),
        SizedBox(
          width: 20.w,
        ),
        activityCubit.getOneActivityModel?.data?.progressStatus != "Accepted" ||
                activityCubit.getOneActivityModel?.data?.progressStatus !=
                    "Accepted"
            ? GestureDetector(
                onTap: () {
                  activityCubit.activeActivity(
                      activityCubit.getOneActivityModel?.data?.id ??
                          "Loading...");
                },
                child: Container(
                  width: 120.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadiusDirectional.circular(10.r),
                      border: Border.all(color: darkGrey)),
                  child: CustomText(
                    text: "Accept",
                    size: 16.sp,
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                    alignment: Alignment.center,
                  ),
                ),
              )
            : const SizedBox.shrink()
      ],
    );
  }
}
