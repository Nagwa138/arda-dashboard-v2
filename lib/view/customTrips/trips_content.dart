import 'package:aser_dash_board/constant/color.dart';
import 'package:aser_dash_board/logic/trips_cubit/tripe_cubit.dart';
import 'package:aser_dash_board/logic/trips_cubit/trips_state.dart';
import 'package:aser_dash_board/model/customTrips/customTrip.dart';
import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TripsContent extends StatelessWidget {
  PageController tripsContent = PageController();
  TripsContent({super.key, required this.tripsContent});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TripsCubit, TripsState>(
      builder: (BuildContext context, TripsState state) {
        return Scaffold(
          body: state is GetAllCustomTripsLoading
              ? Center(child: CircularProgressIndicator())
              : Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 30.w, vertical: 30.h),
                      child: CustomText(
                          text: "Trips",
                          alignment: Alignment.centerLeft,
                          size: 20.sp,
                          color: black,
                          fontWeight: FontWeight.w700),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 30.w, vertical: 20.h),
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            color: white),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 10.h, horizontal: 20.w),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    CustomText(
                                        text: "Booking",
                                        size: 20.sp,
                                        color: black,
                                        fontWeight: FontWeight.w600),
                                    SizedBox(
                                      width: 30.w,
                                    ),
                                    CustomText(
                                        text:
                                            "( ${TripsCubit.get(context).getAllCustomTripModel!.totalCount} Booking)",
                                        size: 16.sp,
                                        color: darkGrey,
                                        fontWeight: FontWeight.w500),
                                    Spacer(),
                                  ],
                                ),
                                SizedBox(height: 20.h),
                                CustomTripsTable(
                                  context: context,
                                  bookingTriple: tripsContent,
                                ),
                                SizedBox(height: 20.h),
                                TripsCubit.get(context)
                                            .getAllCustomTripModel!
                                            .totalCount! >
                                        10
                                    ? Row(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              TripsCubit.get(context)
                                                  .scrollLeftCustomTrips();
                                            },
                                            child: Container(
                                              width: 109.w,
                                              height: 40.h,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadiusDirectional
                                                          .circular(10.r),
                                                  border: Border.all(
                                                      color: Colors
                                                          .grey.shade500)),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons
                                                        .keyboard_arrow_left_sharp,
                                                    color: Colors.grey.shade500,
                                                  ),
                                                  CustomText(
                                                    text: "Previous",
                                                    size: 14.sp,
                                                    color: Colors.grey.shade500,
                                                    fontWeight: FontWeight.w600,
                                                    alignment: Alignment.center,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Spacer(),
                                          GestureDetector(
                                            onTap: () {},
                                            child: Container(
                                              width: 80.w,
                                              height: 40.h,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadiusDirectional
                                                          .circular(10.r),
                                                  border: Border.all(
                                                      color: Colors
                                                          .grey.shade500)),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  CustomText(
                                                    text: "Next",
                                                    size: 14.sp,
                                                    color: Colors.grey.shade500,
                                                    fontWeight: FontWeight.w600,
                                                    alignment: Alignment.center,
                                                  ),
                                                  Icon(
                                                    Icons.keyboard_arrow_right,
                                                    color: Colors.grey.shade500,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          )
                                        ],
                                      )
                                    : SizedBox.shrink()
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
        );
      },
      listener: (BuildContext context, TripsState state) {},
    );
  }
}
