import 'package:aser_dash_board/constant/color.dart';
import 'package:aser_dash_board/logic/indivdulCubit/indivadulCubit.dart';
import 'package:aser_dash_board/logic/indivdulCubit/indivadulState.dart';

import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/button/backButton.dart';

class IndividualDetails extends StatelessWidget {
  IndividualDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<IndividualCubit, IndividualState>(
      listener: (context, state) {
        if (state is SendNotificationSuccessful) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.green,
              content: Text('send Successful'),
              duration: Duration(seconds: 2),
            ),
          );
          IndividualCubit.get(context).titleNotification.clear();
          IndividualCubit.get(context).contentNotification.clear();
        }

        if (state is ChangeStatusActiveSuccessful) {
          IndividualCubit.get(context).loadOne(IndividualCubit.get(context)
              .getTravellerDate!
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
        } else if (state is ChangeStatusActiveError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text(state.error),
              duration: Duration(seconds: 2),
            ),
          );
        } else if (state is PickDateChangeStatusSSuccessfulState) {
          IndividualCubit.get(context).changeStatusIndivadulRestrict(
              IndividualCubit.get(context)
                  .getTravellerDate!
                  .data!
                  .id
                  .toString());
        } else if (state is ChangeStatusRejectedSuccessful) {
          IndividualCubit.get(context).loadOne(IndividualCubit.get(context)
              .getTravellerDate!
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
        } else if (state is ChangeStatusRejectedError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text(state.error),
              duration: Duration(seconds: 2),
            ),
          );
        } else if (state is ChangeStatusUnRestrictSuccessful) {
          IndividualCubit.get(context).loadOne(IndividualCubit.get(context)
              .getTravellerDate!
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
        } else if (state is ChangeStatusUnRestrictError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text(state.error),
              duration: Duration(seconds: 2),
            ),
          );
        } else if (state is ChangeStatusDeleteSuccessful) {
          IndividualCubit.get(context).loadOne(IndividualCubit.get(context)
              .getTravellerDate!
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
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: SingleChildScrollView(
            child: state is GetTravellerLoading
                ? const Padding(
                    padding: EdgeInsets.all(30.0),
                    child: Center(child: CircularProgressIndicator()),
                  )
                : Column(
                    children: [
                      Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 25.h, horizontal: 30.w),
                          child: backButton(
                            onTap: () {
                              Navigator.pop(context);
                              IndividualCubit.get(context)
                                  .getAllIndividual(skip: 0, take: 10);
                            },
                          )),
                      SizedBox(
                        height: 20.h,
                      ),
                      SizedBox(
                        height: 50.h,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 60.w,
                          ),
                          Expanded(
                              flex: 60,
                              child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 30.w, vertical: 10.h),
                                  decoration: BoxDecoration(
                                      color: white,
                                      borderRadius:
                                          BorderRadiusDirectional.circular(
                                              20.r)),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          CustomText(
                                              text: "Notification",
                                              size: 20.sp,
                                              color: black,
                                              fontWeight: FontWeight.w600),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 25.h,
                                      ),
                                      CustomText(
                                          text: "Notification Title",
                                          size: 14.sp,
                                          color: black,
                                          alignment: Alignment.centerLeft,
                                          fontWeight: FontWeight.w700),
                                      SizedBox(
                                        height: 5.h,
                                      ),
                                      SizedBox(
                                        width: 600.w,
                                        child: TextFormField(
                                          controller:
                                              IndividualCubit.get(context)
                                                  .titleNotification,
                                          maxLines: 1,
                                          minLines: 1,
                                          validator: (value) {},
                                          style: TextStyle(
                                            fontSize: 16.sp,
                                            color: Colors.black,
                                          ),
                                          decoration: InputDecoration(
                                            //filled: true,

                                            fillColor: Color.fromRGBO(
                                                247, 247, 247, 1),
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                              horizontal: 13.w,
                                              vertical: 5.h,
                                            ),
                                            constraints: BoxConstraints(
                                              minHeight: 64.h,
                                              minWidth: 372.w,
                                            ),

                                            hintStyle: TextStyle(
                                                fontSize: 16.sp,
                                                color: darkGrey,
                                                fontWeight: FontWeight.w400),
                                            hintText: 'Title',
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8.r),
                                              borderSide:
                                                  BorderSide(color: orange),
                                            ),
                                          ),
                                        ),
                                      ),
                                      CustomText(
                                          text: "Notification Content",
                                          size: 14.sp,
                                          color: black,
                                          alignment: Alignment.centerLeft,
                                          fontWeight: FontWeight.w700),
                                      SizedBox(
                                        height: 5.h,
                                      ),
                                      SizedBox(
                                        width: 600.w,
                                        child: TextFormField(
                                          controller:
                                              IndividualCubit.get(context)
                                                  .contentNotification,
                                          maxLines: 4,
                                          minLines: 3,
                                          validator: (value) {},
                                          style: TextStyle(
                                            fontSize: 16.sp,
                                            color: Colors.black,
                                          ),
                                          decoration: InputDecoration(
                                            //filled: true,

                                            fillColor: Color.fromRGBO(
                                                247, 247, 247, 1),
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                              horizontal: 13.w,
                                              vertical: 5.h,
                                            ),
                                            constraints: BoxConstraints(
                                              minHeight: 64.h,
                                              minWidth: 372.w,
                                            ),

                                            hintStyle: TextStyle(
                                                fontSize: 16.sp,
                                                color: darkGrey,
                                                fontWeight: FontWeight.w400),
                                            hintText: 'Placeholder',
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8.r),
                                              borderSide:
                                                  BorderSide(color: orange),
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              IndividualCubit.get(context)
                                                  .sendNotification(
                                                      ownerId:
                                                          IndividualCubit.get(
                                                                  context)
                                                              .getTravellerDate!
                                                              .data!
                                                              .id
                                                              .toString());
                                            },
                                            child: Container(
                                              width: 120.w,
                                              height: 40.h,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadiusDirectional
                                                        .circular(10.r),
                                                color: orange,
                                              ),
                                              child: CustomText(
                                                text: "Send",
                                                size: 18.sp,
                                                color: white,
                                                fontWeight: FontWeight.w400,
                                                alignment: Alignment.center,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ))),
                          SizedBox(
                            width: 60.w,
                          ),
                          Expanded(
                            flex: 40,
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
                                              text: IndividualCubit.get(context)
                                                      .getTravellerDate
                                                      ?.data
                                                      ?.email ??
                                                  "Loading...",
                                              size: 14.sp,
                                              color: black,
                                              fontWeight: FontWeight.w600,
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
                                              text: " : Status  ",
                                              size: 14.sp,
                                              color: black,
                                              fontWeight: FontWeight.w700,
                                            ),
                                            SizedBox(
                                              width: 5.w,
                                            ),
                                            Row(
                                              children: [
                                                CustomText(
                                                  text: IndividualCubit.get(
                                                              context)
                                                          .getTravellerDate
                                                          ?.data
                                                          ?.status ??
                                                      "Loading...",
                                                  size: 14.sp,
                                                  color: IndividualCubit.get(
                                                                      context)
                                                                  .getTravellerDate
                                                                  ?.data
                                                                  ?.status ==
                                                              "Restricted" ||
                                                          IndividualCubit.get(
                                                                      context)
                                                                  .getTravellerDate
                                                                  ?.data
                                                                  ?.status ==
                                                              "Deleted"
                                                      ? Colors.red
                                                      : Colors.green,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                                SizedBox(
                                                  width: 20.w,
                                                ),
                                                IndividualCubit.get(context)
                                                            .getTravellerDate
                                                            ?.data
                                                            ?.status ==
                                                        "Restricted"
                                                    ? Row(
                                                        children: [
                                                          CustomText(
                                                            text: "Till",
                                                            size: 14.sp,
                                                            color: Colors.red,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                          SizedBox(
                                                            width: 10.w,
                                                          ),
                                                          CustomText(
                                                            text: IndividualCubit
                                                                    .get(
                                                                        context)
                                                                .restricted
                                                                .text
                                                                .trim(),
                                                            size: 14.sp,
                                                            color: Colors.red,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        ],
                                                      )
                                                    : SizedBox.shrink()
                                              ],
                                            ),
                                            SizedBox(
                                              height: 20.h,
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        IndividualCubit.get(context)
                                                    .getTravellerDate
                                                    ?.data
                                                    ?.status ==
                                                "Deleted"
                                            ? GestureDetector(
                                                onTap: () {
                                                  IndividualCubit.get(context)
                                                      .changeStatusIndivadulActive(
                                                          IndividualCubit.get(
                                                                      context)
                                                                  .getTravellerDate
                                                                  ?.data
                                                                  ?.id
                                                                  .toString() ??
                                                              "Loading...");
                                                },
                                                child: Container(
                                                  width: 180.w,
                                                  height: 40.h,
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadiusDirectional
                                                              .circular(10.r),
                                                      border: Border.all(
                                                          color: darkGrey)),
                                                  child: CustomText(
                                                    text: "Active",
                                                    size: 16.sp,
                                                    color: Colors.green,
                                                    fontWeight: FontWeight.w600,
                                                    alignment: Alignment.center,
                                                  ),
                                                ),
                                              )
                                            : Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      IndividualCubit.get(
                                                              context)
                                                          .changeStatusIndivadulDelete(
                                                              IndividualCubit.get(
                                                                          context)
                                                                      .getTravellerDate
                                                                      ?.data
                                                                      ?.id
                                                                      .toString() ??
                                                                  "Loading...");
                                                    },
                                                    child: Container(
                                                      width: 120.w,
                                                      height: 40.h,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadiusDirectional
                                                                  .circular(
                                                                      10.r),
                                                          border: Border.all(
                                                              color: darkGrey)),
                                                      child: CustomText(
                                                        text: "Delete  ",
                                                        size: 16.sp,
                                                        color: Colors.red,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        alignment:
                                                            Alignment.center,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 20.w,
                                                  ),
                                                  IndividualCubit.get(context)
                                                              .getTravellerDate
                                                              ?.data
                                                              ?.status ==
                                                          "Pending"
                                                      ? GestureDetector(
                                                          onTap: () {
                                                            IndividualCubit.get(
                                                                    context)
                                                                .changeStatusIndivadulActive(IndividualCubit.get(
                                                                            context)
                                                                        .getTravellerDate
                                                                        ?.data
                                                                        ?.id
                                                                        .toString() ??
                                                                    "Loading...");
                                                          },
                                                          child: Container(
                                                            width: 120.w,
                                                            height: 40.h,
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadiusDirectional
                                                                        .circular(10
                                                                            .r),
                                                                border: Border.all(
                                                                    color:
                                                                        darkGrey)),
                                                            child: CustomText(
                                                              text: "Active ",
                                                              size: 16.sp,
                                                              color:
                                                                  Colors.green,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                            ),
                                                          ),
                                                        )
                                                      : IndividualCubit.get(
                                                                      context)
                                                                  .getTravellerDate
                                                                  ?.data
                                                                  ?.status ==
                                                              "Restricted"
                                                          ? GestureDetector(
                                                              onTap: () {
                                                                IndividualCubit.get(
                                                                        context)
                                                                    .changeStatusIndivadulUnRestrict(IndividualCubit.get(context)
                                                                            .getTravellerDate
                                                                            ?.data
                                                                            ?.id
                                                                            .toString() ??
                                                                        "Loading...");
                                                              },
                                                              child: Container(
                                                                width: 120.w,
                                                                height: 40.h,
                                                                decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadiusDirectional.circular(10
                                                                            .r),
                                                                    border: Border.all(
                                                                        color:
                                                                            darkGrey)),
                                                                child:
                                                                    CustomText(
                                                                  text:
                                                                      "UnRestrict",
                                                                  size: 16.sp,
                                                                  color: Colors
                                                                      .green,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  alignment:
                                                                      Alignment
                                                                          .center,
                                                                ),
                                                              ),
                                                            )
                                                          : GestureDetector(
                                                              onTap: () {
                                                                IndividualCubit.get(
                                                                        context)
                                                                    .PickDateChangeRestricted(
                                                                  context:
                                                                      context,
                                                                  controller: IndividualCubit
                                                                          .get(
                                                                              context)
                                                                      .restricted,
                                                                  firstDate:
                                                                      DateTime
                                                                          .now(),
                                                                  lastDate:
                                                                      DateTime(
                                                                          2030),
                                                                );
                                                              },
                                                              child: Container(
                                                                width: 120.w,
                                                                height: 40.h,
                                                                decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadiusDirectional.circular(10
                                                                            .r),
                                                                    border: Border.all(
                                                                        color:
                                                                            darkGrey)),
                                                                child:
                                                                    CustomText(
                                                                  text:
                                                                      "Restrict ",
                                                                  size: 16.sp,
                                                                  color: black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  alignment:
                                                                      Alignment
                                                                          .center,
                                                                ),
                                                              ),
                                                            )
                                                ],
                                              ),
                                        SizedBox(
                                          height: 40.h,
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 20.w),
                                          child: CustomText(
                                            text: "Owner profile",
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
                                              CustomText(
                                                text: " : Name",
                                                size: 14.sp,
                                                color: black,
                                                fontWeight: FontWeight.w700,
                                                alignment: Alignment.centerLeft,
                                              ),
                                              SizedBox(
                                                width: 10.h,
                                              ),
                                              CustomText(
                                                text:
                                                    IndividualCubit.get(context)
                                                            .getTravellerDate
                                                            ?.data
                                                            ?.userName ??
                                                        "Loading...",
                                                size: 14.sp,
                                                color: black,
                                                fontWeight: FontWeight.w400,
                                                alignment:
                                                    Alignment.centerRight,
                                              ),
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
                                              CustomText(
                                                text: ": Email Address",
                                                size: 14.sp,
                                                color: black,
                                                fontWeight: FontWeight.w700,
                                                alignment: Alignment.centerLeft,
                                              ),
                                              SizedBox(
                                                width: 10.h,
                                              ),
                                              Text(
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                IndividualCubit.get(context)
                                                        .getTravellerDate
                                                        ?.data
                                                        ?.email ??
                                                    "Loading...",
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  color: black,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              )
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
                                              CustomText(
                                                text: ": Gender",
                                                size: 14.sp,
                                                color: black,
                                                fontWeight: FontWeight.w700,
                                                alignment: Alignment.centerLeft,
                                              ),
                                              SizedBox(
                                                width: 10.h,
                                              ),
                                              CustomText(
                                                text:
                                                    IndividualCubit.get(context)
                                                            .getTravellerDate
                                                            ?.data
                                                            ?.gender ??
                                                        "Loading...",
                                                size: 14.sp,
                                                color: black,
                                                fontWeight: FontWeight.w400,
                                                alignment:
                                                    Alignment.centerRight,
                                              ),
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
                                              CustomText(
                                                text: ": Phone Number",
                                                size: 14.sp,
                                                color: black,
                                                fontWeight: FontWeight.w700,
                                                alignment: Alignment.centerLeft,
                                              ),
                                              SizedBox(
                                                width: 10.h,
                                              ),
                                              CustomText(
                                                text:
                                                    IndividualCubit.get(context)
                                                            .getTravellerDate
                                                            ?.data
                                                            ?.phoneNumber ??
                                                        "Loading...",
                                                size: 14.sp,
                                                color: black,
                                                fontWeight: FontWeight.w400,
                                                alignment:
                                                    Alignment.centerRight,
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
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
