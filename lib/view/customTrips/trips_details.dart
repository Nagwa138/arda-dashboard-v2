import 'package:aser_dash_board/constant/color.dart';
import 'package:aser_dash_board/logic/trips_cubit/tripe_cubit.dart';
import 'package:aser_dash_board/logic/trips_cubit/trips_state.dart';
import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTripsDetails extends StatelessWidget {
  PageController customTrips = PageController();
  CustomTripsDetails({super.key,required this.customTrips});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TripsCubit,TripsState>(
      listener: (context,state){
        if(state is ActiveSuccessful) {

          TripsCubit.get(context).detailsCustomTrips(TripsCubit.get(context).getdetailsCustomTripModel!.data!.id.toString());
        }
      },
      builder: (context,state){
        return Scaffold(
          body:

          state is DetailsCustomTripsLoading ? Center(child: CircularProgressIndicator()) :
          Padding(
            padding:  EdgeInsets.symmetric(vertical: 40.h),
            child: Column(
              children: [

                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
                  child: Row(
                    children: [
                      CustomText(
                          text: "Home",
                          size: 12.sp,
                          color: darkGrey,
                          fontWeight: FontWeight.w600),
                      SizedBox(
                        width: 5.w,
                      ),
                      GestureDetector(
                          onTap: () {
                            customTrips.animateToPage(0,
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeIn);
                            TripsCubit.get(context).getAllCustomTrips(skip: 0, take: 10);
                          },
                          child: CustomText(
                              text: "Trips<<",
                              size: 12.sp,
                              color: darkGrey,
                              fontWeight: FontWeight.w600)),
                      CustomText(
                          text: "${TripsCubit.get(context).getdetailsCustomTripModel!.data!.title.toString()}<<",
                          size: 12.sp,
                          color: black,
                          fontWeight: FontWeight.w700),
                    ],
                  ),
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
                              borderRadius: BorderRadiusDirectional.circular(20.r)),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                    text: "Trip Information",
                                    size: 20.sp,
                                    color: black,
                                    fontWeight: FontWeight.w600),
                                SizedBox(
                                  height: 30.h,
                                ),
                                CustomText(
                                    text: "Trip Title",
                                    size: 16.sp,
                                    color: black,
                                    fontWeight: FontWeight.w700),
                                SizedBox(
                                  height: 20.h,
                                ),
                                CustomText(
                                    text: TripsCubit.get(context).getdetailsCustomTripModel!.data!.title.toString(),
                                    size: 14.sp,
                                    color: darkGrey,
                                    fontWeight: FontWeight.w700),

                                SizedBox(
                                  height: 20.h,
                                ),

                                CustomText(
                                    text: "About",
                                    size: 16.sp,
                                    color: text,
                                    fontWeight: FontWeight.w600),
                                SizedBox(
                                  height: 20.h,
                                ),
                                Text(
                                  TripsCubit.get(context).getdetailsCustomTripModel!.data!.description.toString(),
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      color: black,
                                      fontWeight: FontWeight.w400),
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),



                              ],
                            ),
                          ),
                        )),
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
                                BorderRadiusDirectional.circular(20.r)),
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 10.h),
                              child: Column(
                                children: [

                                  CustomText(
                                    text: "${TripsCubit.get(context).getdetailsCustomTripModel!.data!.name}",
                                    size: 20.sp,
                                    color: black,
                                    fontWeight: FontWeight.w600,
                                    textDecoration: TextDecoration.underline,
                                  ),
                                  SizedBox(
                                    height: 20.h,
                                  ),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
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
                                      CustomText(
                                        text:


                                        TripsCubit.get(context).getdetailsCustomTripModel!.data!.isActive == true ?
                                        "Active" : "InActive",
                                        size: 14.sp,
                                        color:

                                        TripsCubit.get(context).getdetailsCustomTripModel!.data!.isActive == true ?
                                        Colors.green : Colors.red,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 20.h,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [

                                      GestureDetector(
                                        onTap: (){
                                          TripsCubit.get(context).activeTrips(TripsCubit.get(context).getdetailsCustomTripModel!.data!.id.toString());
                                        },
                                        child: Container(
                                          width: 120.w,
                                          height: 40.h,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadiusDirectional.circular(
                                                  10.r),
                                              border: Border.all(color: darkGrey)),
                                          child: CustomText(
                                            text:
                                            TripsCubit.get(context).getdetailsCustomTripModel!.data!.isActive == false ?

                                            "Active " : "InActive",
                                            size: 16.sp,
                                            color:
                                            TripsCubit.get(context).getdetailsCustomTripModel!.data!.isActive == false ?
                                            Colors.green : Colors.red,
                                            fontWeight: FontWeight.w600,
                                            alignment: Alignment.center,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 20.h,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                                    child: CustomText(
                                      text: "Trip Details",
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
                                    padding:  EdgeInsets.symmetric(horizontal: 40.w),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomText(
                                          text:
                                          "Destination",
                                          size: 14.sp,
                                          color: black,
                                          fontWeight: FontWeight.w600,alignment: Alignment.centerLeft,),

                                        CustomText(
                                          text:
                                          "${TripsCubit.get(context).getdetailsCustomTripModel!.data!.destination}",
                                          size: 14.sp,
                                          color: black,
                                          fontWeight: FontWeight.w600,alignment: Alignment.centerLeft,),

                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 20.h,),

                                  Padding(
                                    padding:  EdgeInsets.symmetric(horizontal: 40.w),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomText(
                                          text:
                                          "Group Size",
                                          size: 14.sp,
                                          color: black,
                                          fontWeight: FontWeight.w600,alignment: Alignment.centerLeft,),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 20.h,),

                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 40.w),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                      children: [
                                        Row(

                                          children: [
                                            Image.asset(
                                                "assets/images/home/group.png"),
                                            SizedBox(width: 5.w,),
                                            SizedBox(
                                              width: 150.w,
                                              child: Text(
                                                "${TripsCubit.get(context).getdetailsCustomTripModel!.data!.groupSize.toString()} People",
                                                style: TextStyle(
                                                    fontSize: 16.sp,

                                                    color: black,
                                                    fontWeight: FontWeight.w400
                                                ),
                                              ),
                                            )
                                          ],
                                        ),



                                      ],
                                    ),
                                  ),


                                  SizedBox(height: 20.h,),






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
