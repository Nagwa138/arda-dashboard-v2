import 'package:aser_dash_board/constant/color.dart';
import 'package:aser_dash_board/logic/AcommandtionCubit/accomandtion_state.dart';
import 'package:aser_dash_board/logic/productCubit/product_state.dart';
import 'package:aser_dash_board/logic/productCubit/products_cubit.dart';
import 'package:aser_dash_board/widgets/button/backButton.dart';
import 'package:aser_dash_board/widgets/button/customButton.dart';
import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:aser_dash_board/widgets/formField/custom_edit_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart';

class Editproduct extends StatelessWidget {
  Editproduct({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductCubit, ProductState>(
      listener: (context, state) {
        if (state is UpdateProductSuccessful) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.green,
              content: Text('Change Successful'),
              duration: Duration(seconds: 2),
            ),
          );
        } else if (state is UpdateProductError) {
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
          body: state is UpdateProductLoading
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
                                ProductCubit.get(context).loadOne(
                                    ProductCubit.get(context)
                                        .getProductDetailsModel!
                                        .data!
                                        .productId!
                                        .toString());
                              },
                            ),
                            CustomButton(
                              height: 40,
                              size: 20,
                              function: () {
                                ProductCubit.get(context).updateProduct();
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
                                    text: "Product Details",
                                    size: 20.sp,
                                    color: orange,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  CustomEditTextField(
                                    label: 'Product Title',
                                    hintText: 'Enter Product title',
                                    controller: ProductCubit.get(context)
                                        .nameController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Product Description',
                                    hintText: 'Enter Product description',
                                    minLines: 3,
                                    maxLines: 8,
                                    controller: ProductCubit.get(context)
                                        .descriptionController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Product Price',
                                    hintText: 'Enter Product price',
                                    controller: ProductCubit.get(context)
                                        .priceController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Is Delivery Available?',
                                    hintText: 'Enter Delivery Availability',
                                    controller: ProductCubit.get(context)
                                        .isDeliveryAvailableController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Shipping Cost',
                                    hintText: 'Enter Shipping Cost',
                                    controller: ProductCubit.get(context)
                                        .shippingCostController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Location',
                                    hintText: 'Enter Location',
                                    controller: ProductCubit.get(context)
                                        .locationController,
                                  ),
                                  SizedBox(height: 20.h),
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
                                    label: 'Rules & Cancellation Policy',
                                    hintText:
                                        'Enter Rules & Cancellation Policy',
                                    minLines: 3,
                                    maxLines: 8,
                                    controller: ProductCubit.get(context)
                                        .rulesAndCancellationPolicyController,
                                  ),
                                  CustomEditTextField(
                                    label: 'Additional Information',
                                    hintText: 'Enter Additional Information',
                                    minLines: 3,
                                    maxLines: 8,
                                    controller: ProductCubit.get(context)
                                        .importantInformationController,
                                  ),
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
