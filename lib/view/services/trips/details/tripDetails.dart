import 'package:aser_dash_board/constant/color.dart';
import 'package:aser_dash_board/logic/trips_cubit/tripe_cubit.dart';
import 'package:aser_dash_board/logic/trips_cubit/trips_state.dart';
import 'package:aser_dash_board/view/services/trips/details/detailsTripEdit.dart';
import 'package:aser_dash_board/view/services/trips/insigth/insightsTriple.dart';
import 'package:aser_dash_board/widgets/button/backButton.dart';
import 'package:aser_dash_board/widgets/button/customEditWidget.dart';
import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:aser_dash_board/widgets/formField/info_row_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../widgets/input/ReasonRejecWidget.dart';

class TripDetails extends StatelessWidget {
  TripDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<TripsCubit, TripsState>(
        listener: (context, state) {
          if (state is ActiveSuccessful) {
            TripsCubit.get(context).getOneTripsMethod(
                TripsCubit.get(context).getOneTripsModel!.data!.id.toString());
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
          } else if (state is DeleteTripsSuccessful) {
            TripsCubit.get(context).getAllTrips(skip: 0, take: 10);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: Colors.green,
                content: Text('delete Successful'),
                duration: Duration(seconds: 2),
              ),
            );
          } else if (state is DeleteTripsError) {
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
          final photoUrl =
              TripsCubit.get(context).getOneTripsModel?.data?.photo;
          var tripsCubit = TripsCubit.get(context);
          return SingleChildScrollView(
            child: state is GetOneTripsLoading ||
                    state is DeleteTripsLoading ||
                    state is ActiveLoading
                ? const Center(child: CircularProgressIndicator())
                : Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 45.w, vertical: 20.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            backButton(onTap: () {
                              Navigator.pop(context);
                              TripsCubit.get(context)
                                  .reasonRejectController
                                  .clear();
                              TripsCubit.get(context)
                                  .getAllTrips(skip: 0, take: 10);
                            }),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 60, vertical: 25),
                              child: CustomEditWidget(onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BlocProvider.value(
                                      value: TripsCubit.get(context),
                                      child: TripDetailsEdit(),
                                    ),
                                  ),
                                );
                                TripsCubit.get(context)
                                    .fillControllersFromApiToEdit();
                              }),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 45.w),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                TripsCubit.get(context).toggle(0);
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BlocProvider.value(
                                      value: TripsCubit.get(context),
                                      child: TripDetails(),
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                width: 167.w,
                                height: 50.h,
                                color: TripsCubit.get(context).change == 0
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
                                      color: TripsCubit.get(context).change == 0
                                          ? white
                                          : black,
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    CustomText(
                                      text: "Service",
                                      size: 14.sp,
                                      color: TripsCubit.get(context).change == 0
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
                                TripsCubit.get(context).toggle(2);
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BlocProvider.value(
                                      value: TripsCubit.get(context),
                                      child: InsightsTrips(),
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                width: 167.w,
                                height: 50.h,
                                color: TripsCubit.get(context).change == 2
                                    ? orange
                                    : white,
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Image.asset(
                                      "assets/images/home/chart.png",
                                      color: TripsCubit.get(context).change == 2
                                          ? white
                                          : black,
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    CustomText(
                                      text: "Insights",
                                      size: 14.sp,
                                      color: TripsCubit.get(context).change == 2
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
                              flex: 60,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 30.w, vertical: 10.h),
                                decoration: BoxDecoration(
                                    color: white,
                                    borderRadius:
                                        BorderRadiusDirectional.circular(20.r)),
                                child: SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                          text:
                                              "${TripsCubit.get(context).getOneTripsModel?.data?.title}" ??
                                                  " ",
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
                                        "${TripsCubit.get(context).getOneTripsModel?.data?.description}" ??
                                            " ",
                                        style: TextStyle(
                                            fontSize: 14.sp,
                                            color: black,
                                            fontWeight: FontWeight.w400),
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      CustomText(
                                          text: "Rules",
                                          size: 16.sp,
                                          color: text,
                                          fontWeight: FontWeight.w600),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      Text(
                                        (TripsCubit.get(context)
                                                    .getOneTripsModel
                                                    ?.data
                                                    ?.rulesAndCancellationPolicy ??
                                                "No rules")
                                            .toString(),
                                        style: TextStyle(
                                            fontSize: 14.sp,
                                            color: black,
                                            fontWeight: FontWeight.w400),
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          showDialog(
                                            context: context,
                                            builder: (contextm) => AlertDialog(
                                              content: Container(
                                                child: (photoUrl != null &&
                                                        photoUrl
                                                            .startsWith('http'))
                                                    ? Image.network(
                                                        (TripsCubit.get(context)
                                                                .getOneTripsModel
                                                                ?.data
                                                                ?.photo)
                                                            .toString(),
                                                        fit: BoxFit.cover,
                                                      )
                                                    : Image.asset(
                                                        'assets/images/arda.jpg',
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
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(15.r),
                                          child: (photoUrl != null &&
                                                  photoUrl.startsWith('http'))
                                              ? Image.network(
                                                  (TripsCubit.get(context)
                                                          .getOneTripsModel
                                                          ?.data
                                                          ?.photo)
                                                      .toString(),
                                                  fit: BoxFit.cover,
                                                )
                                              : Image.asset(
                                                  'assets/images/arda.jpg',
                                                  fit: BoxFit.cover,
                                                ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      CustomText(
                                          text: "Important Information",
                                          size: 16.sp,
                                          color: text,
                                          fontWeight: FontWeight.w600),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      Text(
                                        TripsCubit.get(context)
                                                .getOneTripsModel
                                                ?.data
                                                ?.importantInformation ??
                                            "No information",
                                        style: TextStyle(
                                            fontSize: 14.sp,
                                            color: black,
                                            fontWeight: FontWeight.w400),
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      CustomText(
                                          text: "What's included",
                                          size: 16.sp,
                                          color: text,
                                          fontWeight: FontWeight.w600),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      Text(
                                        "${TripsCubit.get(context).getOneTripsModel?.data?.whatsIncluded ?? "No included"}",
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
                                                  child: (photoUrl != null &&
                                                          photoUrl.startsWith(
                                                              'http'))
                                                      ? Image.network(
                                                          (TripsCubit.get(
                                                                      context)
                                                                  .getOneTripsModel
                                                                  ?.data
                                                                  ?.photo)
                                                              .toString(),
                                                          fit: BoxFit.cover,
                                                        )
                                                      : Image.asset(
                                                          'assets/images/arda.jpg',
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
                                            radius: 40,
                                            backgroundColor:
                                                Colors.grey.shade200,
                                            backgroundImage: (photoUrl !=
                                                        null &&
                                                    photoUrl.startsWith('http'))
                                                ? NetworkImage(photoUrl)
                                                : null, // لو null مش هنحط صورة
                                            child: (photoUrl == null ||
                                                    !photoUrl
                                                        .startsWith('http'))
                                                ? Image.asset(
                                                    'assets/images/arda.jpg',
                                                    fit: BoxFit.cover,
                                                  )
                                                : null,
                                          ),
                                        ),
                                        CustomText(
                                          text: TripsCubit.get(context)
                                                  .getOneTripsModel
                                                  ?.data
                                                  ?.companyName ??
                                              "N/A".toString(),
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
                                              text: TripsCubit.get(context)
                                                      .getOneTripsModel
                                                      ?.data
                                                      ?.ownerName ??
                                                  "N/A".toString(),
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
                                            CustomText(
                                              text: TripsCubit.get(context)
                                                      .getOneTripsModel
                                                      ?.data
                                                      ?.progressStatus
                                                      .toString() ??
                                                  "InProgress",
                                              size: 14.sp,
                                              color: TripsCubit.get(context)
                                                          .getOneTripsModel
                                                          ?.data
                                                          ?.progressStatus ==
                                                      "Accepted"
                                                  ? Colors.green
                                                  : Colors.red,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 5.h,
                                        ),
                                        Visibility(
                                          visible: TripsCubit.get(context)
                                                  .getOneTripsModel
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
                                                text: TripsCubit.get(context)
                                                        .getOneTripsModel
                                                        ?.data
                                                        ?.rejectionReason
                                                        .toString() ??
                                                    "InProgress",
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
                                          tripCubit: tripsCubit,
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10.w),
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
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 20.w),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              InfoRowItem(
                                                labelText: "providerName",
                                                iconPath:
                                                    "assets/images/home/location.png",
                                                valueText:
                                                    TripsCubit.get(context)
                                                            .getOneTripsModel
                                                            ?.data
                                                            ?.providerName ??
                                                        "N/A",
                                                valueWidth: 100,
                                              ),
                                              InfoRowItem(
                                                labelText: "Duration In Hours",
                                                iconPath:
                                                    "assets/images/home/location.png",
                                                valueText:
                                                    "${TripsCubit.get(context).getOneTripsModel?.data?.durationInHours ?? "N/A"}",
                                                valueWidth: 150.w,
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 20.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              InfoRowItem(
                                                labelText: "Meeting Point",
                                                iconPath:
                                                    "assets/images/home/location.png",
                                                valueText:
                                                    TripsCubit.get(context)
                                                            .getOneTripsModel
                                                            ?.data
                                                            ?.meetingPoint ??
                                                        "N/A",
                                                valueWidth: 100.w,
                                              ),
                                              InfoRowItem(
                                                labelText: "End Point",
                                                iconPath:
                                                    "assets/images/home/location.png",
                                                valueText:
                                                    TripsCubit.get(context)
                                                            .getOneTripsModel
                                                            ?.data
                                                            ?.endPoint ??
                                                        "N/A",
                                                valueWidth: 150.w,
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 20.w),
                                          child: CustomText(
                                            text: "Ticket Price",
                                            size: 14.sp,
                                            color: Colors.green,
                                            alignment: Alignment.centerLeft,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        Row(
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 20.w),
                                              child: CustomText(
                                                text:
                                                    "${TripsCubit.get(context).getOneTripsModel?.data?.price.toString()} ",
                                                size: 14.sp,
                                                color: darkGrey,
                                                alignment: Alignment.centerLeft,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 20.w),
                                              child: CustomText(
                                                text: " EGP / person ",
                                                size: 14.sp,
                                                color: darkGrey,
                                                alignment: Alignment.centerLeft,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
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
          );
        },
      ),
    );
  }
}

class stateWidget extends StatelessWidget {
  const stateWidget({
    super.key,
    required this.tripCubit,
  });

  final TripsCubit tripCubit;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        tripCubit.getOneTripsModel?.data?.progressStatus == "Rejected" ||
                tripCubit.getOneTripsModel?.data?.progressStatus == "InProgress"
            ? SizedBox.shrink()
            : Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (tripCubit.reasonRejectController.text
                          .trim()
                          .isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                                  Text("Please enter the rejection reason")),
                        );
                        return;
                      }

                      tripCubit.deleteTrips(
                        tripCubit.getOneTripsModel?.data?.id ?? "delete",
                      );
                    },
                    child: Container(
                      width: 100.w,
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
                    width: 250.w,
                    child: ReasonRejectInput(
                      controller: tripCubit.reasonRejectController,
                      onChanged: (value) {
                        tripCubit.reasonReject = value;
                      },
                    ),
                  ),
                ],
              ),
        SizedBox(
          width: 20.w,
        ),
        tripCubit.getOneTripsModel?.data?.progressStatus != "Accepted" ||
                tripCubit.getOneTripsModel?.data?.progressStatus != "Accepted"
            ? GestureDetector(
                onTap: () {
                  tripCubit.activeTrips(
                      tripCubit.getOneTripsModel?.data?.id ?? "Accepted");
                },
                child: Container(
                  width: 100.w,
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
