
import 'package:aser_dash_board/constant/color.dart';
import 'package:aser_dash_board/logic/booking/bookingActivityAndTripsCubit/booking_activity_andtrips.dart';
import 'package:aser_dash_board/logic/trips_cubit/tripe_cubit.dart';
import 'package:aser_dash_board/widgets/customText/customtext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTripsTable extends StatelessWidget {
  final PageController bookingTriple;
  BuildContext context;

  CustomTripsTable({super.key, required this.bookingTriple,required this.context});

  List<DataRow> _createRows() {
    return List.generate(
      TripsCubit.get(context).getAllCustomTripModel!.data!.length,
          (index) => DataRow(

        onSelectChanged: (selected) {
          if (selected != null && selected) {
            TripsCubit.get(context).detailsCustomTrips(
            TripsCubit.get(context).getAllCustomTripModel!.data![index].id.toString()
            );
          }
          bookingTriple.animateToPage(1, duration: Duration(milliseconds: 300), curve: Curves.easeIn);
        },
        cells: [
          DataCell(CustomText(text: "${TripsCubit.get(context).getAllCustomTripModel!.data![index].userName}", size: 14.sp, color: Color.fromRGBO(93, 102, 121, 1), fontWeight: FontWeight.w400)),
          DataCell(Text("${TripsCubit.get(context).getAllCustomTripModel!.data![index].tripName}", style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: const Color.fromRGBO(93, 102, 121, 1)
          ))),

          DataCell(CustomText(text: "${TripsCubit.get(context).getAllCustomTripModel!.data![index].date}", size: 14.sp, color: Color.fromRGBO(93, 102, 121, 1), fontWeight: FontWeight.w400)),

          DataCell(
            CustomText(text:
            TripsCubit.get(context).getAllCustomTripModel!.data![index].isActive == true ?
            "Active" : "InActive", size: 14.sp, color:
            TripsCubit.get(context).getAllCustomTripModel!.data![index].isActive == true ? Colors.green :
            Colors.red
                , fontWeight: FontWeight.w400),
          ),


        ],
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        showCheckboxColumn: false,
        columns: [
          DataColumn(label: CustomText(text: "Name", size: 14.sp, color: const Color.fromRGBO(93, 102, 121, 1), fontWeight: FontWeight.w700)),
          DataColumn(label: CustomText(text: "tripName", size: 14.sp, color: const Color.fromRGBO(93, 102, 121, 1), fontWeight: FontWeight.w700)),
          DataColumn(label: CustomText(text: "Order date", size: 14.sp, color: const Color.fromRGBO(93, 102, 121, 1), fontWeight: FontWeight.w700)),
          DataColumn(label: CustomText(text: "Status", size: 14.sp, color: const Color.fromRGBO(93, 102, 121, 1), fontWeight: FontWeight.w700)),


        ],
        rows: _createRows(),
      ),
    );
  }
}
