import 'package:aser_dash_board/logic/trips_cubit/tripe_cubit.dart';
import 'package:aser_dash_board/view/customTrips/trips_content.dart';
import 'package:aser_dash_board/view/customTrips/trips_details.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomTrips extends StatelessWidget {
  PageController customerTrips = PageController();
  CustomTrips({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) =>
          TripsCubit()..getAllCustomTrips(skip: 0, take: 10),
      child: PageView(
        controller: customerTrips,
        children: [
          TripsContent(tripsContent: customerTrips),
          // CustomTripsDetails(customTrips: customerTrips,)
        ],
      ),
    );
  }
}
