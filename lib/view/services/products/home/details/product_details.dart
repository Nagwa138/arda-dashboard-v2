import 'package:aser_dash_board/constant/color.dart';
import 'package:aser_dash_board/logic/productCubit/product_state.dart';
import 'package:aser_dash_board/logic/productCubit/products_cubit.dart';
import 'package:aser_dash_board/view/services/products/home/details/editProduct.dart';
import 'package:aser_dash_board/view/services/products/home/insight/insigthProduct.dart';
import 'package:aser_dash_board/widgets/button/backButton.dart';

import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:aser_dash_board/widgets/input/ReasonRejecWidget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../widgets/button/customEditWidget.dart';

class ProductDetails extends StatelessWidget {
  ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<ProductCubit, ProductState>(
        listener: (context, state) {
          if (state is ActiveSuccessful) {
            ProductCubit.get(context).getProductDetails(
                ProductCubit.get(context)
                        .getProductDetailsModel
                        ?.data
                        ?.productId ??
                    "N/A".toString());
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
          } else if (state is DeleteProductSuccessful) {
            ProductCubit.get(context).getAllProduct(skip: 0, take: 10);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: Colors.green,
                content: Text('delete Successful'),
                duration: Duration(seconds: 2),
              ),
            );
          } else if (state is DeleteProductError) {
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
          return SingleChildScrollView(
            child: state is GetProductDetailsLoading ||
                    state is ActiveLoading ||
                    state is DeleteProductLoading
                ? const Center(
                    child: Center(child: CircularProgressIndicator()))
                : Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 45.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            backButton(onTap: () {
                              Navigator.pop(context);
                              ProductCubit.get(context).addtionalDate.clear();
                              ProductCubit.get(context).craft = null;
                              ProductCubit.get(context)
                                  .getAllProduct(skip: 0, take: 10);
                            }),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 60, vertical: 25),
                              child: CustomEditWidget(onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BlocProvider.value(
                                      value: ProductCubit.get(context),
                                      child: Editproduct(),
                                    ),
                                  ),
                                );
                                ProductCubit.get(context)
                                    .fillControllersFromApiToEdit();
                              }),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 45.w),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                ProductCubit.get(context).toggle(0);
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BlocProvider.value(
                                      value: ProductCubit.get(context),
                                      child: ProductDetails(),
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                width: 167.w,
                                height: 50.h,
                                color: ProductCubit.get(context).change == 0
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
                                          ProductCubit.get(context).change == 0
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
                                          ProductCubit.get(context).change == 0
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
                                ProductCubit.get(context).toggle(2);
                                ProductCubit.get(context).getProductInsight(
                                    ProductCubit.get(context)
                                            .getProductDetailsModel
                                            ?.data
                                            ?.productId
                                            .toString() ??
                                        "N/A");
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BlocProvider.value(
                                      value: ProductCubit.get(context),
                                      child: InsightsProducts(),
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                width: 167.w,
                                height: 50.h,
                                color: ProductCubit.get(context).change == 2
                                    ? orange
                                    : white,
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Image.asset(
                                      "assets/images/home/chart.png",
                                      color: black,
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    CustomText(
                                      text: "Insights",
                                      size: 14.sp,
                                      color: black,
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
                              flex: 2,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadiusDirectional.circular(20.r),
                                  color: white,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 20.h, horizontal: 20.w),
                                  child: Column(
                                    children: [
                                      CustomText(
                                        text: "Products details",
                                        size: 20.sp,
                                        color: black,
                                        fontWeight: FontWeight.bold,
                                        alignment: Alignment.centerLeft,
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      Row(
                                        children: [
                                          CustomText(
                                            text: ProductCubit.get(context)
                                                    .getProductDetailsModel
                                                    ?.data
                                                    ?.productName ??
                                                "N/A".toString(),
                                            size: 16.sp,
                                            color: black,
                                            fontWeight: FontWeight.w600,
                                            alignment: Alignment.centerLeft,
                                          ),
                                          SizedBox(
                                            width: 20.w,
                                          ),
                                          CustomText(
                                            text: ProductCubit.get(context)
                                                    .getProductDetailsModel
                                                    ?.data
                                                    ?.category ??
                                                "N/A".toString(),
                                            size: 16.sp,
                                            color: darkGrey,
                                            fontWeight: FontWeight.w500,
                                            alignment: Alignment.centerLeft,
                                          ),
                                          SizedBox(
                                            width: 20.w,
                                          ),
                                          CustomText(
                                            text:
                                                "${ProductCubit.get(context).getProductDetailsModel?.data?.price ?? "N/A"} ",
                                            size: 16.sp,
                                            color: orange,
                                            fontWeight: FontWeight.w500,
                                            alignment: Alignment.centerLeft,
                                          ),
                                          CustomText(
                                            text: " EGP / ",
                                            size: 16.sp,
                                            color: orange,
                                            fontWeight: FontWeight.w500,
                                            alignment: Alignment.centerLeft,
                                          ),
                                          SizedBox(
                                            width: 20.w,
                                          ),
                                          CustomText(
                                            text:
                                                "Shipping Cost: ${ProductCubit.get(context).getProductDetailsModel?.data?.shippingCost ?? "N/A"} ",
                                            size: 16.sp,
                                            color: orange,
                                            fontWeight: FontWeight.w500,
                                            alignment: Alignment.centerLeft,
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      CustomText(
                                        text: "Description",
                                        size: 16.sp,
                                        color: black,
                                        fontWeight: FontWeight.bold,
                                        alignment: Alignment.centerLeft,
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      CustomText(
                                        text: ProductCubit.get(context)
                                                .getProductDetailsModel
                                                ?.data
                                                ?.description
                                                .toString() ??
                                            "N/A",
                                        size: 16.sp,
                                        color: black,
                                        fontWeight: FontWeight.w600,
                                        alignment: Alignment.centerLeft,
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      SizedBox(
                                        height: 500.h,
                                        width: 500.w,
                                        child: GridView.builder(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 24.w, vertical: 20.h),
                                          itemCount: ProductCubit.get(context)
                                                  .getProductDetailsModel
                                                  ?.data
                                                  ?.images
                                                  ?.length ??
                                              1,
                                          gridDelegate:
                                              SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 2,
                                            crossAxisSpacing: 100.0.w,
                                            mainAxisSpacing: 16.0,
                                            childAspectRatio: 1,
                                          ),
                                          itemBuilder: (context, index) =>
                                              GestureDetector(
                                            onTap: () {
                                              showDialog(
                                                context: context,
                                                builder: (contextm) =>
                                                    AlertDialog(
                                                  content: Container(
                                                    child: (ProductCubit.get(
                                                                            context)
                                                                        .getProductDetailsModel
                                                                        ?.data
                                                                        ?.images?[
                                                                    index] !=
                                                                null &&
                                                            (ProductCubit.get(
                                                                            context)
                                                                        .getProductDetailsModel
                                                                        ?.data
                                                                        ?.images?[index] ??
                                                                    "N/A")
                                                                .startsWith("http"))
                                                        ? Image.network(
                                                            (ProductCubit.get(
                                                                        context)
                                                                    .getProductDetailsModel
                                                                    ?.data
                                                                    ?.images?[index])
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
                                            child: Container(
                                              width: 155.w,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadiusDirectional
                                                          .circular(15.r)),
                                              child: ProductCard(
                                                imgnetwork: ProductCubit.get(
                                                                context)
                                                            .getProductDetailsModel
                                                            ?.data
                                                            ?.images?[index] !=
                                                        null &&
                                                    (ProductCubit.get(context)
                                                                .getProductDetailsModel
                                                                ?.data
                                                                ?.images?[index] ??
                                                            "N/A")
                                                        .startsWith("http"),
                                                imageUrl: (ProductCubit.get(
                                                                context)
                                                            .getProductDetailsModel
                                                            ?.data
                                                            ?.images?[index] ??
                                                        "N/A")
                                                    .toString(),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      CustomText(
                                        text: "Rules  & Cancellation",
                                        size: 16.sp,
                                        color: black,
                                        fontWeight: FontWeight.bold,
                                        alignment: Alignment.centerLeft,
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      CustomText(
                                        text: ProductCubit.get(context)
                                                .getProductDetailsModel
                                                ?.data
                                                ?.rulesAndCancellationPolicy
                                                .toString() ??
                                            "Loading...",
                                        size: 16.sp,
                                        color: black,
                                        fontWeight: FontWeight.w600,
                                        alignment: Alignment.centerLeft,
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      CustomText(
                                        text: "Important Information",
                                        size: 16.sp,
                                        color: black,
                                        fontWeight: FontWeight.bold,
                                        alignment: Alignment.centerLeft,
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      CustomText(
                                        text: ProductCubit.get(context)
                                                .getProductDetailsModel
                                                ?.data
                                                ?.importantInformation
                                                .toString() ??
                                            "Loading...",
                                        size: 16.sp,
                                        color: black,
                                        fontWeight: FontWeight.w600,
                                        alignment: Alignment.centerLeft,
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      Row(
                                        children: [
                                          CustomText(
                                            text: " ? is delivery available",
                                            size: 16.sp,
                                            color: black,
                                            fontWeight: FontWeight.bold,
                                            alignment: Alignment.centerLeft,
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          CustomText(
                                            text: ProductCubit.get(context)
                                                    .getProductDetailsModel
                                                    ?.data
                                                    ?.isDeliveryAvailable
                                                    .toString() ??
                                                "Loading...",
                                            size: 16.sp,
                                            color: black,
                                            fontWeight: FontWeight.w600,
                                            alignment: Alignment.centerLeft,
                                          ),
                                          SizedBox(
                                            height: 20.h,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              )),
                          SizedBox(
                            width: 20.w,
                          ),
                          Expanded(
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
                                                  child: (ProductCubit.get(
                                                                      context)
                                                                  .getProductDetailsModel
                                                                  ?.data
                                                                  ?.logo !=
                                                              null &&
                                                          (ProductCubit.get(
                                                                          context)
                                                                      .getProductDetailsModel
                                                                      ?.data
                                                                      ?.logo ??
                                                                  "N/A")
                                                              .startsWith(
                                                                  "http"))
                                                      ? Image.network(
                                                          (ProductCubit.get(
                                                                      context)
                                                                  .getProductDetailsModel
                                                                  ?.data
                                                                  ?.logo)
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
                                            backgroundImage: (ProductCubit.get(
                                                                context)
                                                            .getProductDetailsModel
                                                            ?.data
                                                            ?.logo !=
                                                        null &&
                                                    (ProductCubit.get(context)
                                                                .getProductDetailsModel
                                                                ?.data
                                                                ?.logo ??
                                                            "N/A")
                                                        .startsWith('http'))
                                                ? NetworkImage(
                                                    ProductCubit.get(context)
                                                        .getProductDetailsModel!
                                                        .data!
                                                        .logo
                                                        .toString())
                                                : null, // لو null مش هنحط صورة
                                            child: (ProductCubit.get(context)
                                                            .getProductDetailsModel
                                                            ?.data
                                                            ?.logo ==
                                                        null ||
                                                    !(ProductCubit.get(context)
                                                                .getProductDetailsModel
                                                                ?.data
                                                                ?.logo ??
                                                            "N/A")
                                                        .startsWith('http'))
                                                ? Image.asset(
                                                    'assets/images/arda.jpg',
                                                    fit: BoxFit.cover,
                                                  )
                                                : null,
                                          ),
                                        ),
                                        CustomText(
                                          text: ProductCubit.get(context)
                                                  .getProductDetailsModel
                                                  ?.data
                                                  ?.company ??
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
                                              text: ProductCubit.get(context)
                                                      .getProductDetailsModel
                                                      ?.data
                                                      ?.owner ??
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
                                              text: ProductCubit.get(context)
                                                      .getProductDetailsModel
                                                      ?.data
                                                      ?.progressStatus
                                                      .toString() ??
                                                  "N/A",
                                              size: 14.sp,
                                              color: ProductCubit.get(context)
                                                          .getProductDetailsModel
                                                          ?.data
                                                          ?.progressStatus
                                                          .toString() ==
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
                                          visible: ProductCubit.get(context)
                                                  .getProductDetailsModel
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
                                                text: ProductCubit.get(context)
                                                        .getProductDetailsModel
                                                        ?.data
                                                        ?.rejectionReason
                                                        .toString() ??
                                                    "N/A",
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
                                          productCubit:
                                              ProductCubit.get(context),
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
                                                  text: ProductCubit.get(
                                                              context)
                                                          .getProductDetailsModel
                                                          ?.data
                                                          ?.location
                                                          ?.toString() ??
                                                      "N/A",
                                                  size: 16.sp,
                                                  color: black,
                                                  fontWeight: FontWeight.w400),
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 40.w),
                                                child: CustomText(
                                                  text: ProductCubit.get(
                                                              context)
                                                          .getProductDetailsModel
                                                          ?.data
                                                          ?.addressLink ??
                                                      "N/A".toString(),
                                                  size: 16.sp,
                                                  color: orange,
                                                  fontWeight: FontWeight.w400,
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  textDecoration:
                                                      TextDecoration.underline,
                                                ),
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
                                              Image.asset(
                                                  "assets/images/home/phon.png"),
                                              CustomText(
                                                  text: ProductCubit.get(
                                                              context)
                                                          .getProductDetailsModel
                                                          ?.data
                                                          ?.phone ??
                                                      "N/A".toString(),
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
                                                text: ProductCubit.get(context)
                                                        .getProductDetailsModel
                                                        ?.data
                                                        ?.website ??
                                                    "N/A".toString(),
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

class ProductCard extends StatelessWidget {
  final String imageUrl;
  bool imgnetwork;

  ProductCard({Key? key, required this.imageUrl, this.imgnetwork = true})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(10.0)),
              child: imgnetwork
                  ? Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                    )
                  : Image.asset(
                      'assets/images/arda.jpg',
                      fit: BoxFit.cover,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class stateWidget extends StatelessWidget {
  const stateWidget({
    super.key,
    required this.productCubit,
  });

  final ProductCubit productCubit;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        productCubit.getProductDetailsModel?.data?.progressStatus ==
                    "Rejected" ||
                productCubit.getProductDetailsModel?.data?.progressStatus ==
                    "InProgress"
            ? SizedBox.shrink()
            : Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (productCubit.reasonRejectController.text
                          .trim()
                          .isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                                  Text("Please enter the rejection reason")),
                        );
                        return;
                      }

                      productCubit.deleteProduct(
                        productCubit.getProductDetailsModel?.data?.productId ??
                            "N/A",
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
                      controller: productCubit.reasonRejectController,
                      onChanged: (value) {
                        productCubit.reasonReject = value;
                      },
                    ),
                  ),
                ],
              ),
        SizedBox(
          width: 15.w,
        ),
        productCubit.getProductDetailsModel?.data?.progressStatus !=
                    "Accepted" ||
                productCubit.getProductDetailsModel?.data?.progressStatus !=
                    "Accepted"
            ? GestureDetector(
                onTap: () {
                  productCubit.activeProduct(
                      productCubit.getProductDetailsModel?.data?.productId ??
                          "Loading...");
                },
                child: Container(
                  width: 100.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadiusDirectional.circular(10.r),
                      border: Border.all(color: darkGrey)),
                  child: CustomText(
                    text: "Accept",
                    size: 14.sp,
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
