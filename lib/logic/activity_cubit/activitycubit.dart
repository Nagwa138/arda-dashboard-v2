import 'dart:convert';
import 'dart:io';

import 'package:aser_dash_board/logic/activity_cubit/activity_state.dart';
import 'package:aser_dash_board/model/accomandtion/review.dart';
import 'package:aser_dash_board/model/activity/activitymodel.dart';
import 'package:aser_dash_board/model/activity/getInsightModel/getInsightModelActivity.dart';
import 'package:aser_dash_board/model/activity/get_one_activity.dart';
import 'package:aser_dash_board/model/activity/getselectCompany/getSelectCompany.dart';
import 'package:aser_dash_board/repositories/api/api%20consumer/apiConsumer.dart';
import 'package:aser_dash_board/repositories/api/enpoint/enpoint.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class ActivityCubit extends Cubit<ActivityState> {
  ActivityCubit() : super(HomeInatialState());

  static ActivityCubit get(context) => BlocProvider.of(context);
  final storage = new GetStorage();

  TextEditingController startDate = TextEditingController();
  TextEditingController endDate = TextEditingController();
  TextEditingController addtionalDate = TextEditingController();
  GetActivityModel? getActivityModel;
  TextEditingController titleActivity = TextEditingController();
  TextEditingController priceActivity = TextEditingController();
  TextEditingController hourActivity = TextEditingController();
  TextEditingController descriptionActivity = TextEditingController();
  TextEditingController activityStartDate = TextEditingController();
  TextEditingController activityEndDate = TextEditingController();
  TextEditingController search = TextEditingController();
  TextEditingController reasonRejectController = TextEditingController();

  ///////////////////////Edit controller////////////////////
  TextEditingController nameAcvityController = TextEditingController();
  TextEditingController descriptionAcvityController = TextEditingController();
  TextEditingController durationInHoursController = TextEditingController();
  TextEditingController pricPerPersonController = TextEditingController();
  TextEditingController activityLocationController = TextEditingController();
  TextEditingController providerNameController = TextEditingController();
  TextEditingController workTimeController = TextEditingController();
  TextEditingController whatsIncludedController = TextEditingController();
  TextEditingController rulesAndCancellationPolicyController =
      TextEditingController();
  TextEditingController importantInformationController =
      TextEditingController();

  int change = 0;
  int skip = 0;
  int take = 10;
  GetAllCompanyModel? getAllCompanyModel;
  String? choosesMonthActivity;
  List<String> month = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
  ];
  File? image;
  List hours = [
    "22-4-2024",
    "4-8-3695",
    "1-4-4562",
    "2-4-2023",
  ];

  /// choose hours
  String? choseHours;
  String? accomandtionType;
  String? status;
  String? selectCompanyVar;
  GetOneActivity? getOneActivityModel;
  GetReviewModel? getReviewModel;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String? chooseMonthInsight;
  String? reasonReject;

  void fillControllersFromApiToEdit() {
    nameAcvityController.text = getOneActivityModel?.data?.name ?? 'N/A';
    descriptionAcvityController.text =
        getOneActivityModel?.data?.description ?? 'N/A';
    durationInHoursController.text =
        getOneActivityModel?.data?.durationInHours.toString() ?? 'N/A';
    pricPerPersonController.text =
        getOneActivityModel?.data?.pricePerPerson.toString() ?? 'N/A';
    activityLocationController.text =
        getOneActivityModel?.data?.activityLocation ?? 'N/A';
    providerNameController.text = getOneActivityModel?.data?.providerName ?? '';
    workTimeController.text =
        (getOneActivityModel?.data?.workTimes ?? "N/A").toString();
    whatsIncludedController.text =
        getOneActivityModel?.data?.whatsIncluded ?? 'N/A';
    rulesAndCancellationPolicyController.text =
        getOneActivityModel?.data?.rulesAndCancellationPolicy ?? 'N/A';
    importantInformationController.text =
        getOneActivityModel?.data?.importantInformation ?? 'N/A';
  }

  void chooseMonthActivityInsight(value) {
    chooseMonthInsight = value;
    emit(ChoosesMonthActivityInsightLoaded());
  }

  void choseHoursFunction(value) {
    emit(StartDate());
    choseHours = value;
    emit(EndStart());
  }

  void toggle(int check) {
    change = check;
    emit(changeBackGround());
  }

  void chooseMonthActivity(value) {
    choosesMonthActivity = value;
    emit(ChoosesMonthActivityLoaded());
  }

  Future getImage(ImageSource imageSource) async {
    var pickerFile = await ImagePicker().pickImage(source: imageSource);
    if (pickerFile != null) {
      image = File(pickerFile.path);
      emit(SuccessfulImage());
    } else {
      emit(ErrorImage());
    }
  }

  void PickDate(
      {context,
      required TextEditingController controller,
      required DateTime firstDate,
      required DateTime lastDate}) async {
    emit(PickDateBlocLoading());
    DateTime? pickDate = await showDatePicker(
        //selectableDayPredicate: ,
        context: context,
        initialDate: DateTime.now(),
        firstDate: firstDate,
        lastDate: lastDate);

    if (pickDate != null) {
      controller.text = pickDate.toString().split(" ")[0];
    }
    emit(PickDateBlocSSuccessfulState());
  }

  void changeAccomandtionype(value) {
    emit(StartDate());
    accomandtionType = value;
    emit(EndStart());
  }

  void changeStatus(value) {
    status = value;
    emit(EndStart());
  }

  void load() async {
    await getAllActivity(skip: 0, take: 10);
    await getCompany();
  }

  /// get activity

  Future getAllActivity({required int skip, required int take}) async {
    emit(GetAllActivityLoading());

    final token = await storage.read('token');

    http.Response response = await ApiConsumer().get(
        uri: search.text.trim().isEmpty && addtionalDate.text.trim().isEmpty
            ? "${EndPoint.apiUrl}Activities/GetAllActivitiesForAdmin?skip=$skip&take=$take"
            : addtionalDate.text.trim().isNotEmpty
                ? "${EndPoint.apiUrl}Activities/GetAllActivitiesForAdmin?AdditionDate=${addtionalDate.text.trim()}&skip=$skip&take=$take"
                : "${EndPoint.apiUrl}Activities/GetAllActivitiesForAdmin?SearchTerm=${search.text.trim()}&skip=$skip&take=$take",
        token: token);
    var responseData = await json.decode(response.body);

    if (response.statusCode == 200) {
      getActivityModel = GetActivityModel.fromJson(responseData);
      emit(GetAllActivitySuccessful());
    } else {
      print(response.body);
      emit(GetAllActivityError(response.body));
    }
  }

  Future<void> updateActivity() async {
    emit(UpdateActivityLoading());

    final token = await storage.read('token');

    var uri = Uri.parse("${EndPoint.apiUrl}Companies/UpdatePartnerActivity");

    // إنشاء ال body
    var body = {
      "Id": getOneActivityModel?.data?.id,
      "Name": nameAcvityController.text,
      "Description": descriptionAcvityController.text,
      "DurationInHours": int.tryParse(durationInHoursController.text) ?? 0,
      "PricePerPerson": double.tryParse(pricPerPersonController.text) ?? 0.0,
      "ActivityLocation": activityLocationController.text,
      "ProviderName": providerNameController.text,
      "WorkTimes": workTimeController.text,
      "WhatsIncluded": whatsIncludedController.text,
      "RulesAndCancellationPolicy": rulesAndCancellationPolicyController.text,
      "ImportantInformation": importantInformationController.text,
    };

    // لو فيه صورة
    http.MultipartRequest request = http.MultipartRequest('POST', uri);
    request.headers['Authorization'] = 'Bearer $token';

    request.fields
        .addAll(body.map((key, value) => MapEntry(key, value.toString())));

    // if (imagePath != null && imagePath.isNotEmpty) {
    //   request.files.add(await http.MultipartFile.fromPath('Image', imagePath));
    // }

    // إرسال الطلب
    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      print("Activity updated successfully");
      emit(UpdateActivitySuccessful());
    } else {
      print(response.body);
      emit(UpdateActivityError(response.body));
    }
  }

  void scrollLeft() {
    if (skip == 0) {
      print("object");
    } else {
      skip = skip - 10;
      getAllActivity(skip: skip, take: 10);
      emit(ScrollSusccessfulLeft());
    }
  }

  void scrollRight() {
    if (skip >= getActivityModel!.totalCount!.toInt()) {
      print("object");
    } else {
      skip = skip + 10;
      getAllActivity(skip: skip, take: 10);

      emit(ScrollSusccessfulRigth());
    }
  }

  getCompany() async {
    var response = await http.get(Uri.parse(EndPoint.getCompanyActivity));
    print(response.body);
    var databody = json.decode(response.body);
    getAllCompanyModel = GetAllCompanyModel.fromJson(databody);

    print("/**************************************$databody");
  }

  void selectCompany(String? value) {
    selectCompanyVar = value;
    emit(SelectCompanySuccessful());
  }

  /// add Activity

  void addActivity() async {
    emit(CreateActivityLoading());
    var token = await storage.read("token");
    var request = http.MultipartRequest(
      "POST",
      Uri.parse(EndPoint.addActivity),
    );

    request.headers['Authorization'] = 'Bearer $token';

    request.fields.addAll({
      'Name': titleActivity.text.trim(),
      'Price': priceActivity.text.trim(),
      'Description': descriptionActivity.text,
      'StartDate': activityStartDate.text,
      'EndDate': activityEndDate.text,
      'CompanyId': selectCompanyVar.toString(),
      'Hours': hourActivity.text.trim()
    });

    if (image != null) {
      request.files
          .add(await http.MultipartFile.fromPath('Image', image!.path));
      var response = await request.send();
      print(response.statusCode);
      var databody = json.decode(await response.stream.bytesToString());
      print(databody);
      if (response.statusCode == 200) {
        emit(CreateActivitySuccessful());
      } else {
        print(databody['message']);
        emit(CreateActivityError(databody['message']));
      }
    } else {
      print("Please pick a logo");
      emit(CreateActivityError('Please pick a logo'));
    }
  }

  ///
  void loadOneActivity(String id) async {
    await getOneActivityMethod(id);
    await getReview(id: id, skip: 0, take: 10);
  }

  Future getOneActivityMethod(String id) async {
    emit(GetOneActivityLoading());

    final token = await storage.read('token');

    http.Response response = await ApiConsumer().get(
        uri: "${EndPoint.apiUrl}Activities/GetActiviteDetailsForAdmin?Id=$id",
        token: token);
    var responseData = await json.decode(response.body);

    if (response.statusCode == 200) {
      getOneActivityModel = GetOneActivity.fromJson(responseData);
      emit(GetOneActivitySuccessful());
    } else {
      print(response.body);
      emit(GetOneActivityError(response.body));
    }
  }

  ///
  Future getReview(
      {required String id, required int skip, required int take}) async {
    emit(GetReviewLoading());

    final token = await storage.read('token');

    http.Response response = await ApiConsumer().get(
        uri:
            "${EndPoint.apiUrl}Reviews/Admin/GeAccomodationReviewsForAdmin?AccomodationId=$id&skip=$skip&take=$take",
        token: token);
    var responseData = await json.decode(response.body);

    if (response.statusCode == 200) {
      getReviewModel = GetReviewModel.fromJson(responseData);
      emit(GetReviewSuccessful());
    } else {
      print(response.body);
      emit(GetReviewError(response.body));
    }
  }

  String? fixInsight;
  GetInsightActivityModel? getInsightActivityModel;

  Future getProfitsInsightActivity(String id) async {
    emit(GetInsightLoading());

    final token = await storage.read('token');
    print("tokn is person blog = $token");
    http.Response response = await ApiConsumer().get(
        uri: fixInsight == null
            ? "${EndPoint.apiUrl}Activities/GetActiviteInsights?ActivityId=$id"
            : "${EndPoint.apiUrl}Activities/GetActiviteInsights?ActivityId=$id&MonthOrYear=Month&Month=$fixInsight",
        token: token);
    var responseData = await json.decode(response.body);
    if (response.statusCode == 200) {
      getInsightActivityModel = GetInsightActivityModel.fromJson(responseData);

      emit(GetInsightSuccessful());
    } else {
      print(response.body);
      emit(GetInsightError(response.body));
    }
  }

  void activeActivity(String id) async {
    emit(ActiveLoading());
    var token = await storage.read('token');
    http.Response response = await ApiConsumer().put(
        uri: "${EndPoint.changeStatusAccepted}$id&ServiceType=2",
        rawData: {},
        token: token);
    var jsonBody = json.decode(response.body);
    if (response.statusCode == 200) {
      print(response.body);
      emit(ActiveSuccessful());
    } else {
      print(response.body);
      emit(ActiveError(jsonBody['message']));
    }
  }

  void deleteActivity(String id) async {
    emit(DeleteActivityLoading());
    var token = await storage.read('token');
    http.Response response = await ApiConsumer().put(
        uri:
            "${EndPoint.changeStatusRejected}$id&ServiceType=2&reason=$reasonReject",
        rawData: {},
        token: token);
    var jsonBody = json.decode(response.body);
    if (response.statusCode == 200) {
      print(response.body);
      loadOneActivity(getOneActivityModel?.data?.id ?? "Loading...");
      emit(DeleteActivitySuccessful());
    } else {
      print(response.body);
      emit(DeleteActivityError(jsonBody['message']));
    }
  }
}
