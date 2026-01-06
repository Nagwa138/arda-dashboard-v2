class GetOneTripsModel {
  int? statusCode;
  String? message;
  Data? data;

  GetOneTripsModel({this.statusCode, this.message, this.data});

  GetOneTripsModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['statusCode'] = this.statusCode;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? tripType;
  String? photo;
  String? id;
  String? companyName;
  String? ownerName;
  String? meetingPoint;
  // String   ? destination;
  //var duration;
  String? title;
  // var groupSize;
  var price;
  bool? isPricePerPerson;
  String? description;
  // String? tripRoles;
  // String? movementDate;
  // String? arrivalDate;
  String? progressStatus;
  String? rejectionReason;
  String? providerName;
  var durationInHours;
  String? endPoint;
  String? whatsIncluded;
  String? rulesAndCancellationPolicy;
  String? importantInformation;
  // String? specialNotesOrRequests;
  // var estimatedBudgetPerPerson;
  // String? mobileNumber;
  // String? availableLanguages;
  // String? typeOfTransportation;

  Data({
    this.tripType,
    this.photo,
    this.id,
    this.companyName,
    this.ownerName,
    this.meetingPoint,
    this.title,
    this.price,
    this.isPricePerPerson,
    this.description,
    this.progressStatus,
    this.rejectionReason,
    this.providerName,
    this.durationInHours,
    this.endPoint,
    this.whatsIncluded,
    this.rulesAndCancellationPolicy,
    this.importantInformation,
  });

  Data.fromJson(Map<String, dynamic> json) {
    tripType = json['tripType'];
    photo = json['photo'];
    id = json['id'];
    companyName = json['companyName'];
    ownerName = json['ownerName'];
    meetingPoint = json['meetingPoint'];
    title = json['title'];
    price = json['price'];
    isPricePerPerson = json['isPricePerPerson'];
    description = json['description'];
    progressStatus = json['progressStatus'];
    rejectionReason = json['rejectionReason'];
    providerName = json['providerName'];
    durationInHours = json['durationInHours'];
    endPoint = json['endPoint'];
    whatsIncluded = json['whatsIncluded'];
    rulesAndCancellationPolicy = json['rulesAndCancellationPolicy'];
    importantInformation = json['importantInformation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['tripType'] = this.tripType;
    data['photo'] = this.photo;
    data['id'] = this.id;
    data['companyName'] = this.companyName;
    data['ownerName'] = this.ownerName;
    data['meetingPoint'] = this.meetingPoint;
    data['title'] = this.title;
    data['price'] = this.price;
    data['isPricePerPerson'] = this.isPricePerPerson;
    data['description'] = this.description;
    data['progressStatus'] = this.progressStatus;
    data['rejectionReason'] = this.rejectionReason;
    data['providerName'] = this.providerName;
    data['durationInHours'] = this.durationInHours;
    data['endPoint'] = this.endPoint;
    data['whatsIncluded'] = this.whatsIncluded;
    data['rulesAndCancellationPolicy'] = this.rulesAndCancellationPolicy;
    data['importantInformation'] = this.importantInformation;

    return data;
  }
}
