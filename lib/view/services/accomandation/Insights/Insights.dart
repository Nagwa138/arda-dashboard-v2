import 'package:aser_dash_board/constant/color.dart';
import 'package:aser_dash_board/constant/table/tableAccomandtion.dart';
import 'package:aser_dash_board/logic/AcommandtionCubit/accomandtion_Cubit.dart';
import 'package:aser_dash_board/logic/AcommandtionCubit/accomandtion_state.dart';
import 'package:aser_dash_board/widgets/button/backButton.dart';

import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../detailsServicesAccomandtion/detailsServicesAccomandtion.dart';

class Insights extends StatelessWidget {
  Insights({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AccomandtionCubit, AccomandtionState>(
      listener: (context, state) {},
      builder: (context, state) {
        var insightCubit = AccomandtionCubit.get(context);
        return Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
                    child: backButton(onTap: () {
                      Navigator.pop(context);
                      AccomandtionCubit.get(context).status = null;
                      AccomandtionCubit.get(context).statusNumber = null;
                      AccomandtionCubit.get(context)
                          .getAllAccomandtion(skip: 0, take: 10);
                    })),

                SizedBox(
                  height: 20.h,
                ),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          AccomandtionCubit.get(context).toggle(0);
                          AccomandtionCubit.get(context).getReview(
                              id: (AccomandtionCubit.get(context)
                                          .getOneAccomandtionModel
                                          ?.data
                                          ?.serviceDetails
                                          ?.serviceId ??
                                      0)
                                  .toString(),
                              skip: 0,
                              take: 1);
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BlocProvider.value(
                                value: AccomandtionCubit.get(context),
                                child: DetailsServices(),
                              ),
                            ),
                          );
                        },
                        child: Container(
                          width: 167.w,
                          height: 50.h,
                          color: AccomandtionCubit.get(context).change == 0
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
                                    AccomandtionCubit.get(context).change == 0
                                        ? white
                                        : black,
                              ),
                              SizedBox(
                                width: 10.w,
                              ),
                              CustomText(
                                text: "Service",
                                size: 14.sp,
                                color:
                                    AccomandtionCubit.get(context).change == 0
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
                          AccomandtionCubit.get(context).toggle(1);
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BlocProvider.value(
                                value: AccomandtionCubit.get(context),
                                child: Insights(),
                              ),
                            ),
                          );
                        },
                        child: Container(
                          width: 167.w,
                          height: 50.h,
                          color: AccomandtionCubit.get(context).change == 1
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
                                    AccomandtionCubit.get(context).change == 1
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
                                    AccomandtionCubit.get(context).change == 1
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

                /// left side

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40.w),
                  child: Column(
                    children: [
                      state is GetInsightAccomandtionLoading
                          ? CircularProgressIndicator()
                          : Row(
                              children: [
                                Expanded(
                                    child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusDirectional.circular(
                                              20.r),
                                      color: white),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20.w, vertical: 20.h),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 5.w),
                                              decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: darkGrey),
                                                  //color: orange,
                                                  borderRadius:
                                                      BorderRadiusDirectional
                                                          .circular(10.r)),
                                              child: DropdownButton(
                                                  focusColor: lightGrey,
                                                  dropdownColor: white,
                                                  icon: Icon(
                                                      Icons.keyboard_arrow_down,
                                                      color: orange,
                                                      size: 30.sp),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10.r),
                                                  underline: SizedBox(),
                                                  value: AccomandtionCubit.get(
                                                          context)
                                                      .chooseMonthInsight,
                                                  hint: CustomText(
                                                      text: "Month",
                                                      size: 12.sp,
                                                      color: darkGrey,
                                                      fontWeight:
                                                          FontWeight.w600),
                                                  items: AccomandtionCubit.get(
                                                          context)
                                                      .month
                                                      .map((e) =>
                                                          DropdownMenuItem(
                                                            value: e,
                                                            child: Padding(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                      right:
                                                                          20.w),
                                                              child: CustomText(
                                                                  text: e,
                                                                  color: orange,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700,
                                                                  size: 16.sp),
                                                            ),
                                                          ))
                                                      .toList(),
                                                  onChanged: (val) {
                                                    if (val == "January") {
                                                      AccomandtionCubit.get(
                                                              context)
                                                          .fixInsight = "1";
                                                    } else if (val ==
                                                        "February") {
                                                      AccomandtionCubit.get(
                                                              context)
                                                          .fixInsight = "2";
                                                    } else if (val == "March") {
                                                      AccomandtionCubit.get(
                                                              context)
                                                          .fixInsight = "2";
                                                    } else if (val == "April") {
                                                      AccomandtionCubit.get(
                                                              context)
                                                          .fixInsight = "4";
                                                    } else if (val == "May") {
                                                      AccomandtionCubit.get(
                                                              context)
                                                          .fixInsight = "5";
                                                    } else if (val == "June") {
                                                      AccomandtionCubit.get(
                                                              context)
                                                          .fixInsight = "6";
                                                    } else if (val == "July") {
                                                      AccomandtionCubit.get(
                                                              context)
                                                          .fixInsight = "7";
                                                    } else if (val ==
                                                        "August") {
                                                      AccomandtionCubit.get(
                                                              context)
                                                          .fixInsight = "8";
                                                    } else if (val ==
                                                        "September") {
                                                      AccomandtionCubit.get(
                                                              context)
                                                          .fixInsight = "9";
                                                    } else if (val ==
                                                        "October") {
                                                      AccomandtionCubit.get(
                                                              context)
                                                          .fixInsight = "10";
                                                    } else if (val ==
                                                        "November") {
                                                      AccomandtionCubit.get(
                                                              context)
                                                          .fixInsight = "11";
                                                    } else if (val ==
                                                        "December") {
                                                      AccomandtionCubit.get(
                                                              context)
                                                          .fixInsight = "12";
                                                    }
                                                    print(AccomandtionCubit.get(
                                                            context)
                                                        .fixInsight);
                                                    AccomandtionCubit.get(
                                                            context)
                                                        .chooseMonthAccomandtionInsight(
                                                            val);
                                                  }),
                                            )
                                          ],
                                        ),
                                        SizedBox(
                                          height: 60.h,
                                        ),
                                        Column(
                                          children: [
                                            Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                Column(
                                                  children: [
                                                    CustomText(
                                                      text: insightCubit
                                                              .getInsightModel
                                                              ?.data
                                                              ?.bookingStatus
                                                              ?.total
                                                              .toString() ??
                                                          'Loading...',
                                                      size: 20.sp,
                                                      color: black,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                    CustomText(
                                                      text: 'Total Bookings',
                                                      size: 14.sp,
                                                      color: darkGrey,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  width: 120.sp,
                                                  height: 120.sp,
                                                  child:
                                                      CircularProgressIndicator(
                                                    strokeWidth: 10.w,
                                                    color: orange,
                                                    value: 0.33,
                                                    backgroundColor: black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 5.h,
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 100.h,
                                        ),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.circle,
                                              size: 8.sp,
                                              color: orange,
                                            ),
                                            SizedBox(
                                              width: 15.w,
                                            ),
                                            CustomText(
                                              text: 'Pending',
                                              size: 16.sp,
                                              color: black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            Spacer(),
                                            CustomText(
                                              text: insightCubit
                                                      .getInsightModel
                                                      ?.data
                                                      ?.bookingStatus
                                                      ?.pending
                                                      .toString() ??
                                                  'Loading...',
                                              size: 16.sp,
                                              color: black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ],
                                        ),
                                        Divider(
                                          color: Colors.grey.shade400,
                                        ),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.circle,
                                              size: 8.sp,
                                              color: Colors.brown,
                                            ),
                                            SizedBox(
                                              width: 15.w,
                                            ),
                                            CustomText(
                                              text: 'UpComing',
                                              size: 16.sp,
                                              color: black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            Spacer(),
                                            CustomText(
                                              text: insightCubit
                                                      .getInsightModel
                                                      ?.data
                                                      ?.bookingStatus
                                                      ?.upComming
                                                      .toString() ??
                                                  'Loading...',
                                              size: 16.sp,
                                              color: black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ],
                                        ),
                                        Divider(
                                          color: Colors.grey.shade400,
                                        ),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.circle,
                                              size: 8.sp,
                                              color: Colors.greenAccent,
                                            ),
                                            SizedBox(
                                              width: 15.w,
                                            ),
                                            CustomText(
                                              text: 'Cancel',
                                              size: 16.sp,
                                              color: black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            Spacer(),
                                            CustomText(
                                              text: insightCubit
                                                      .getInsightModel
                                                      ?.data
                                                      ?.bookingStatus
                                                      ?.cancelled
                                                      .toString() ??
                                                  'Loading...',
                                              size: 16.sp,
                                              color: black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ],
                                        ),
                                        Divider(
                                          color: Colors.grey.shade400,
                                        ),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.circle,
                                              size: 8.sp,
                                              color: Colors.green,
                                            ),
                                            SizedBox(
                                              width: 15.w,
                                            ),
                                            CustomText(
                                              text: 'Completed',
                                              size: 16.sp,
                                              color: black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            Spacer(),
                                            CustomText(
                                              text: insightCubit
                                                      .getInsightModel
                                                      ?.data
                                                      ?.bookingStatus
                                                      ?.completed
                                                      .toString() ??
                                                  "Loading...",
                                              size: 16.sp,
                                              color: black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                )),
                                SizedBox(width: 30.w),
                                Expanded(
                                    flex: 2,
                                    child: Column(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                              color: white,
                                              borderRadius:
                                                  BorderRadiusDirectional
                                                      .circular(20.r)),
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 30.w,
                                                vertical: 30.h),
                                            child: Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    CustomText(
                                                      text: "Available Rooms",
                                                      size: 20.sp,
                                                      color: black,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                    SizedBox(
                                                      width: 20.w,
                                                    ),
                                                    CustomText(
                                                      text: "(Today)",
                                                      size: 14.sp,
                                                      color: darkGrey,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                    Spacer(),
                                                    Icon(
                                                      Icons.circle,
                                                      size: 8.sp,
                                                      color: Colors.green,
                                                    ),
                                                    CustomText(
                                                      text: "Available rooms",
                                                      size: 16.sp,
                                                      color: black,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 40.h,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Column(
                                                      children: [
                                                        Image.asset(
                                                            "assets/images/home/room.png"),
                                                        CustomText(
                                                            text: insightCubit
                                                                    .getInsightModel
                                                                    ?.data
                                                                    ?.roomAvailability
                                                                    ?.totalRooms
                                                                    .toString() ??
                                                                "Loading...",
                                                            size: 20.sp,
                                                            color: text,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
                                                        CustomText(
                                                            text: "Rooms",
                                                            size: 16.sp,
                                                            color: darkGrey,
                                                            fontWeight:
                                                                FontWeight.w500)
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      width: 80.w,
                                                    ),
                                                    Column(
                                                      children: [
                                                        Image.asset(
                                                            "assets/images/home/aval.png"),
                                                        CustomText(
                                                            text: insightCubit
                                                                    .getInsightModel
                                                                    ?.data
                                                                    ?.roomAvailability
                                                                    ?.occupiedRooms
                                                                    .toString() ??
                                                                "Loading...",
                                                            size: 20.sp,
                                                            color: text,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
                                                        CustomText(
                                                            text: "Occupied",
                                                            size: 16.sp,
                                                            color: darkGrey,
                                                            fontWeight:
                                                                FontWeight.w500)
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      width: 80.w,
                                                    ),
                                                    Column(
                                                      children: [
                                                        Image.asset(
                                                            "assets/images/home/aval.png"),
                                                        CustomText(
                                                            text: insightCubit
                                                                    .getInsightModel
                                                                    ?.data
                                                                    ?.roomAvailability
                                                                    ?.availableRooms
                                                                    .toString() ??
                                                                "Loading...",
                                                            size: 20.sp,
                                                            color: text,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
                                                        CustomText(
                                                            text: "Available",
                                                            size: 16.sp,
                                                            color: darkGrey,
                                                            fontWeight:
                                                                FontWeight.w500)
                                                      ],
                                                    )
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 40.h,
                                        ),
                                        SizedBox(
                                          height: 250.h,
                                          child: ListView.separated(
                                              scrollDirection: Axis.horizontal,
                                              itemBuilder: (context, index) =>
                                                  Row(
                                                    children: [
                                                      Container(
                                                        height: 250.h,
                                                        width: 160.w,
                                                        decoration: BoxDecoration(
                                                            color: white,
                                                            borderRadius:
                                                                BorderRadiusDirectional
                                                                    .circular(
                                                                        20.r)),
                                                        child: Padding(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  vertical:
                                                                      10.h),
                                                          child: Column(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              CustomText(
                                                                  text: insightCubit
                                                                          .getInsightModel
                                                                          ?.data
                                                                          ?.roomTypeAvailability?[
                                                                              index]
                                                                          .roomType
                                                                          .toString() ??
                                                                      "Loading...",
                                                                  size: 16.sp,
                                                                  color:
                                                                      darkGrey,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500),
                                                              SizedBox(
                                                                height: 10.h,
                                                              ),
                                                              Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  CustomText(
                                                                      text: insightCubit
                                                                          .getInsightModel!
                                                                          .data!
                                                                          .roomTypeAvailability![
                                                                              index]
                                                                          .availableRooms
                                                                          .toString(),
                                                                      size:
                                                                          16.sp,
                                                                      color:
                                                                          black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600),
                                                                  CustomText(
                                                                      text:
                                                                          " ${insightCubit.getInsightModel?.data?.roomAvailability?.totalRooms.toString()}/ ",
                                                                      size:
                                                                          16.sp,
                                                                      color:
                                                                          darkGrey,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500),
                                                                  CustomText(
                                                                      text:
                                                                          " rooms ",
                                                                      size:
                                                                          16.sp,
                                                                      color:
                                                                          darkGrey,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500),
                                                                ],
                                                              ),
                                                              SizedBox(
                                                                height: 10.h,
                                                              ),
                                                              Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  Icon(
                                                                    Icons
                                                                        .circle,
                                                                    size: 8.sp,
                                                                    color: Colors
                                                                        .green,
                                                                  ),
                                                                  CustomText(
                                                                    text:
                                                                        "Available rooms",
                                                                    size: 16.sp,
                                                                    color:
                                                                        black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                  ),
                                                                ],
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                              separatorBuilder:
                                                  (context, index) => SizedBox(
                                                        width: 20.w,
                                                      ),
                                              itemCount: insightCubit
                                                      .getInsightModel
                                                      ?.data
                                                      ?.roomTypeAvailability
                                                      ?.length ??
                                                  0),
                                        )
                                      ],
                                    ))
                              ],
                            ),
                      // SizedBox(height: 30.h,),
                      //
                      // Padding(
                      //   padding:  EdgeInsets.symmetric(horizontal: 0.w,vertical: 30.h),
                      //   child: Container(
                      //
                      //     decoration: BoxDecoration(
                      //         color: white,
                      //         borderRadius: BorderRadiusDirectional.circular(10.r)
                      //     ),
                      //     child: Padding(
                      //       padding:  EdgeInsets.symmetric(horizontal: 0.w),
                      //       child: Container(
                      //
                      //         padding: EdgeInsets.symmetric(horizontal: 0.w,vertical: 10.h),
                      //         decoration: BoxDecoration(
                      //           borderRadius: BorderRadiusDirectional.circular(10.r),
                      //           color: white,
                      //         ),
                      //         child: Column(
                      //           children: [
                      //             Row(
                      //               children: [
                      //                 CustomText(text: "Guests Bookings", size: 20.sp, color: black, fontWeight: FontWeight.w600),
                      //                 SizedBox(width: 30.w,),
                      //                 CustomText(text: "( 196 Guest)", size: 16.sp, color: darkGrey, fontWeight: FontWeight.w500),
                      //
                      //
                      //
                      //
                      //               ],
                      //             ),
                      //             SizedBox(height: 20.h),
                      //             Padding(
                      //
                      //               padding:  EdgeInsets.symmetric(vertical: 10.h),
                      //               child: SizedBox(
                      //
                      //
                      //                 child: TextFormField(
                      //                   controller: TextEditingController(),
                      //                   maxLines: 1,
                      //                   validator: (value) {},
                      //                   style: TextStyle(
                      //                     fontSize: 16.sp,
                      //                     color: Colors.black,
                      //                   ),
                      //                   decoration: InputDecoration(
                      //                     prefixIcon: IconButton(
                      //                       onPressed: () {},
                      //                       icon: Icon(
                      //                         Icons.search,
                      //                         color: darkGrey,
                      //                       ),
                      //                     ),
                      //                     //filled: true,
                      //
                      //                     fillColor: Color.fromRGBO(247, 247, 247, 1),
                      //                     contentPadding: EdgeInsets.symmetric(
                      //                       horizontal: 13.w,
                      //                       vertical: 20.h,
                      //                     ),
                      //                     constraints: BoxConstraints(
                      //                       minHeight: 64.h,
                      //                       minWidth: 372.w,
                      //                     ),
                      //
                      //                     hintStyle: TextStyle(
                      //                       fontSize: 16.sp,
                      //                       color: darkGrey,
                      //                     ),
                      //                     hintText: 'search',
                      //                     border: OutlineInputBorder(
                      //                       borderRadius: BorderRadius.circular(8.r),
                      //                       borderSide: BorderSide(color: orange),
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ),
                      //             ),
                      //             SizedBox(height: 20.h),
                      //             Container(
                      //               width: double.infinity,
                      //
                      //               child: HotelDateTableAccomandtion( tableAccomandtion:  insights),
                      //             ),
                      //             SizedBox(height: 20.h),
                      //             Row(
                      //
                      //               children: [
                      //                 GestureDetector(
                      //                   onTap:(){
                      //
                      //                   },
                      //                   child: Container(
                      //                     width: 109.w,
                      //                     height: 40.h,
                      //                     decoration: BoxDecoration(
                      //                         borderRadius: BorderRadiusDirectional.circular(10.r),
                      //                         border: Border.all(
                      //                             color: Colors.grey.shade500
                      //                         )
                      //                     ),
                      //                     child: Row(
                      //                       children: [
                      //                         Icon(Icons.keyboard_arrow_left_sharp,color : Colors.grey.shade500,),
                      //
                      //                         CustomText(text: "Previous", size: 14.sp, color: Colors.grey.shade500, fontWeight: FontWeight.w600,alignment: Alignment.center,),
                      //                       ],
                      //                     ),
                      //                   ),
                      //                 ),
                      //                 Spacer(),
                      //                 GestureDetector(
                      //                   onTap: (){
                      //
                      //                   },
                      //                   child: Container(
                      //                     width: 80.w,
                      //                     height: 40.h,
                      //                     decoration: BoxDecoration(
                      //                         borderRadius: BorderRadiusDirectional.circular(10.r),
                      //                         border: Border.all(
                      //                             color: Colors.grey.shade500
                      //                         )
                      //                     ),
                      //                     child: Row(
                      //                       mainAxisAlignment: MainAxisAlignment.center,
                      //
                      //                       children: [
                      //
                      //
                      //                         CustomText(text: "Next", size: 14.sp, color: Colors.grey.shade500, fontWeight: FontWeight.w600,alignment: Alignment.center,),
                      //                         Icon(Icons.keyboard_arrow_right,color : Colors.grey.shade500,),
                      //                       ],
                      //                     ),
                      //                   ),
                      //                 )
                      //               ],
                      //             )
                      //
                      //
                      //
                      //
                      //
                      //           ],
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // ),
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
