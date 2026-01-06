import 'package:aser_dash_board/constant/color.dart';
import 'package:aser_dash_board/logic/AcommandtionCubit/accomandtion_state.dart';
import 'package:aser_dash_board/widgets/button/backButton.dart';
import 'package:aser_dash_board/widgets/button/customButton.dart';
import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:aser_dash_board/widgets/formField/custom_edit_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../logic/AcommandtionCubit/accomandtion_Cubit.dart';

class EditAccomandtion extends StatelessWidget {
  EditAccomandtion({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AccomandtionCubit, AccomandtionState>(
      listener: (context, state) {
        if (state is UpdateAccomandationSuccessful) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.green,
              content: Text('Change Successful'),
              duration: Duration(seconds: 2),
            ),
          );
        } else if (state is UpdateAccomandationError) {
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
          body: state is UpdateAccomandationLoading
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
                                AccomandtionCubit.get(context).loadOne(
                                    id: AccomandtionCubit.get(context)
                                        .getOneAccomandtionModel!
                                        .data!
                                        .serviceDetails!
                                        .serviceId
                                        .toString());
                              },
                            ),
                            CustomButton(
                              height: 40,
                              size: 20,
                              function: () {
                                AccomandtionCubit.get(context)
                                    .updateAccomandtion();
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
                                    text: "Accomandation Details",
                                    size: 20.sp,
                                    color: orange,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  CustomEditTextField(
                                    label: 'Service Title',
                                    hintText: 'Enter Service title',
                                    controller: AccomandtionCubit.get(context)
                                        .serviceNameController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Service Description',
                                    hintText: 'Enter Service Description',
                                    minLines: 3,
                                    maxLines: 8,
                                    controller: AccomandtionCubit.get(context)
                                        .serviceDescController,
                                  ),
                                  CustomEditTextField(
                                    label: 'City Name',
                                    hintText: 'Enter City Name',
                                    controller: AccomandtionCubit.get(context)
                                        .cityController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Governorate Name',
                                    hintText: 'Enter Governorate Name',
                                    controller: AccomandtionCubit.get(context)
                                        .governmentController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Language',
                                    hintText: 'Enter Language',
                                    controller: AccomandtionCubit.get(context)
                                        .languageController,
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
                                    label: 'phone number',
                                    hintText: 'Enter description',
                                    controller: AccomandtionCubit.get(context)
                                        .officialPhoneController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Address link',
                                    hintText: 'Enter address link',
                                    controller: AccomandtionCubit.get(context)
                                        .addressLinkController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Address',
                                    hintText: 'Enter address ',
                                    controller: AccomandtionCubit.get(context)
                                        .addressController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Website',
                                    hintText: 'Enter website',
                                    controller: AccomandtionCubit.get(context)
                                        .websiteController,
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
