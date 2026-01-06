import 'package:aser_dash_board/constant/color.dart';
import 'package:aser_dash_board/logic/trips_cubit/tripe_cubit.dart';
import 'package:aser_dash_board/logic/trips_cubit/trips_state.dart';
import 'package:aser_dash_board/widgets/button/backButton.dart';
import 'package:aser_dash_board/widgets/button/customButton.dart';
import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:aser_dash_board/widgets/formField/custom_edit_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart';

class TripDetailsEdit extends StatelessWidget {
  TripDetailsEdit({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TripsCubit, TripsState>(
      listener: (context, state) {
        if (state is UpdateTripSuccessful) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.green,
              content: Text('Change Successful'),
              duration: Duration(seconds: 2),
            ),
          );
        } else if (state is UpdateTripError) {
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
          body: state is UpdateTripLoading
              ? Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      // ===== Header =====
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 30),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            backButton(
                              onTap: () {
                                Navigator.pop(context);
                                TripsCubit.get(context).getOneTripsMethod(
                                    TripsCubit.get(context)
                                            .getOneTripsModel
                                            ?.data
                                            ?.id ??
                                        "Loading...");
                              },
                            ),
                            CustomButton(
                              height: 40,
                              size: 20,
                              function: () {
                                TripsCubit.get(context).updateTrip();
                              },
                              text: "Update",
                              width: 100,
                            )
                          ],
                        ),
                      ),

                      SizedBox(height: 20.h),

                      // ===== Content =====
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ===== Left Column =====
                            Expanded(
                              child: Column(
                                spacing: 25,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: "Trip Details",
                                    size: 20.sp,
                                    color: orange,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  CustomEditTextField(
                                    label: 'Trip Title',
                                    hintText: 'Enter trip title',
                                    controller:
                                        TripsCubit.get(context).titleController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Trip Type',
                                    hintText: 'Enter trip type',
                                    controller: TripsCubit.get(context)
                                        .tripTypeController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Meeting Point',
                                    hintText: 'Enter meeting point',
                                    controller: TripsCubit.get(context)
                                        .meetingPointController,
                                  ),
                                  CustomEditTextField(
                                    label: 'End Point',
                                    hintText: 'Enter end point',
                                    controller: TripsCubit.get(context)
                                        .endPointController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Duration in Hours',
                                    hintText: 'Enter duration in hours',
                                    controller: TripsCubit.get(context)
                                        .durationInHoursController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Price',
                                    hintText: 'Enter price',
                                    controller:
                                        TripsCubit.get(context).priceController,
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(width: 50.w),

                            // ===== Right Column =====
                            Expanded(
                              child: Column(
                                spacing: 25,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: "Other Information",
                                    size: 20.sp,
                                    color: orange,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  CustomEditTextField(
                                    label: 'Description',
                                    hintText: 'Enter description',
                                    minLines: 3,
                                    maxLines: 8,
                                    controller: TripsCubit.get(context)
                                        .descriptionController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Trip Roles',
                                    hintText: 'Enter trip roles',
                                    minLines: 3,
                                    maxLines: 8,
                                    controller: TripsCubit.get(context)
                                        .rulesAndCancellationPolicyController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Provider Name',
                                    hintText: 'Enter provider name',
                                    controller: TripsCubit.get(context)
                                        .providerNameController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Whats Included',
                                    hintText: 'Enter included items',
                                    minLines: 3,
                                    maxLines: 8,
                                    controller: TripsCubit.get(context)
                                        .whatsIncludedController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Important Information',
                                    hintText: 'Enter important info',
                                    minLines: 3,
                                    maxLines: 8,
                                    controller: TripsCubit.get(context)
                                        .importantInformationController,
                                  ),
                                  SizedBox(height: 20.h),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
