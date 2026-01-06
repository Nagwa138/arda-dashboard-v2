
import 'package:aser_dash_board/constant/color.dart';
import 'package:aser_dash_board/logic/auth/auth/authCubit.dart';
import 'package:aser_dash_board/logic/auth/auth/authState.dart';
import 'package:aser_dash_board/widgets/button/customButton.dart';
import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:aser_dash_board/widgets/formField/formField.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForgotPassword extends StatelessWidget {
  var emailController = TextEditingController();

  ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if(state is ForgotPasswordSuccess){
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: Colors.green,
                content: Text('send Successful'),
                duration: Duration(seconds: 2),
              ),

            );
            Navigator.pushNamed(context, "verifyCode",arguments: {
              "email" : AuthCubit.get(context).emailForgotPassword.text.trim()
            });

          }else if(state is ForgotPasswordError){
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
            appBar: AppBar(
              backgroundColor: white,
              elevation: 0.0,
              leading: IconButton(onPressed: (){
                Navigator.pop(context);
              },icon: const Icon(Icons.arrow_back,color: Colors.black),),
            ),
            backgroundColor:white,
            body: Row(

              children: [

                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 20.w),
                      child: Container(
                          width: 568.w,
                          height: 688.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadiusDirectional.circular(20.r),
                              color: orange
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Center(child: Text("Nomadica",style: TextStyle(fontWeight:FontWeight.w700,letterSpacing : 10.w,fontSize: 60.sp,color: white),)),
                              Center(child: Text("Unleash the explorer within you",style: TextStyle(fontWeight:FontWeight.w700,letterSpacing : 5.w ,fontSize: 10.sp,color: white),)),

                            ],
                          )),
                    ),
                  ],
                ),

                Spacer(),

                Container(

                  height: 1024.h,
                  decoration: BoxDecoration(color: white),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [




                      SizedBox(height: 30.h,),
                      Padding(
                        padding: EdgeInsets.only(right: 88.0.w),
                        child: CustomText(
                          text: 'Email',
                          size: 24.sp,
                          color: orange,
                          alignment: Alignment.centerRight,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: 88.0.w),
                        child: inputField(
                          controller: AuthCubit.get(context).emailForgotPassword,
                          height: 56,
                          width: 458,
                          hintText: 'enter Email',
                          validator: () {},
                        ),
                      ),
                      SizedBox(
                        height: 81.h,
                      ),

                      Padding(
                        padding: EdgeInsets.only(right: 88.0.w),
                        child: CustomButton(
                          width: 458.w,
                          height: 72.h,
                          text: 'Confirm',
                          backgroudColor: orange,
                          size: 24.sp,
                          fontWeight: FontWeight.w700,
                          function: () {
                            AuthCubit.get(context).sendCode(email:AuthCubit.get(context).emailForgotPassword.text.trim() );

                            //Navigator.pushNamed(context, "verifyCode");
                          },
                        ),
                      )
                    ],
                  ),
                ),

              ],
            ),
          );
        },
      ),
    );
  }
}
