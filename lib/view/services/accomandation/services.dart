import 'package:aser_dash_board/logic/AcommandtionCubit/accomandtion_Cubit.dart';
import 'package:aser_dash_board/view/services/accomandation/servicesHome/servicesHome.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'Insights/Insights.dart';
import 'detailsServicesAccomandtion/detailsServicesAccomandtion.dart';

class Services extends StatelessWidget {
  Services({super.key});

  PageController servicesController = PageController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (BuildContext context) => AccomandtionCubit()..load(),
        child: HomeServices(
          accomandtion: servicesController,
        ));
  }
}
