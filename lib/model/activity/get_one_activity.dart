class GetOneActivity {
  int? statusCode;
  String? message;
  Data? data;

  GetOneActivity({this.statusCode, this.message, this.data});

  GetOneActivity.fromJson(Map<String, dynamic> json) {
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
  String? id;
  String? name;
  String? description;
  String? image;

  int? durationInHours;
  double? pricePerPerson;
  String? activityLocation;
  String? providerName;
  String? workTimes;
  String? whatsIncluded;
  String? rulesAndCancellationPolicy;
  String? importantInformation;

  String? progressStatus;
  String? rejectionReason;

  CompanyDetails? companyDetails;

  Data(
      {this.id,
      this.name,
      this.description,
      this.image,
      this.durationInHours,
      this.pricePerPerson,
      this.activityLocation,
      this.providerName,
      this.workTimes,
      this.whatsIncluded,
      this.rulesAndCancellationPolicy,
      this.importantInformation,
      this.companyDetails,
      this.progressStatus,
      this.rejectionReason});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    image = json['image'];
    companyDetails = json['companyDetails'] != null
        ? new CompanyDetails.fromJson(json['companyDetails'])
        : null;
    progressStatus = json['progressStatus'];
    rejectionReason = json['rejectionReason'];
    durationInHours = json['durationInHours'];
    pricePerPerson = json['pricePerPerson'];
    activityLocation = json['activityLocation'];
    providerName = json['providerName'];
    workTimes = json['workTimes'];
    whatsIncluded = json['whatsIncluded'];
    rulesAndCancellationPolicy = json['rulesAndCancellationPolicy'];
    importantInformation = json['importantInformation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['image'] = this.image;
    if (this.companyDetails != null) {
      data['companyDetails'] = this.companyDetails!.toJson();
    }
    data['progressStatus'] = this.progressStatus;
    data['rejectionReason'] = this.rejectionReason;
    data['durationInHours'] = this.durationInHours;
    data['pricePerPerson'] = this.pricePerPerson;
    data['activityLocation'] = this.activityLocation;
    data['providerName'] = this.providerName;
    data['workTimes'] = this.workTimes;
    data['whatsIncluded'] = this.whatsIncluded;
    data['rulesAndCancellationPolicy'] = this.rulesAndCancellationPolicy;
    data['importantInformation'] = this.importantInformation;
    return data;
  }
}

class CompanyDetails {
  String? companyId;
  String? image;
  String? title;
  String? owner;
  String? gender;
  String? status;
  Null? address;
  String? addressLink;
  String? phone;
  String? website;
  String? progressStatus;
  String? rejectionReason;

  CompanyDetails(
      {this.companyId,
      this.image,
      this.title,
      this.owner,
      this.gender,
      this.status,
      this.address,
      this.addressLink,
      this.phone,
      this.website,
      this.progressStatus,
      this.rejectionReason});

  CompanyDetails.fromJson(Map<String, dynamic> json) {
    companyId = json['companyId'];
    image = json['image'];
    title = json['title'];
    owner = json['owner'];
    gender = json['gender'];
    status = json['status'];
    address = json['address'];
    addressLink = json['addressLink'];
    phone = json['phone'];
    website = json['website'];
    progressStatus = json['progressStatus'];
    rejectionReason = json['rejectionReason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyId'] = this.companyId;
    data['image'] = this.image;
    data['title'] = this.title;
    data['owner'] = this.owner;
    data['gender'] = this.gender;
    data['status'] = this.status;
    data['address'] = this.address;
    data['addressLink'] = this.addressLink;
    data['phone'] = this.phone;
    data['website'] = this.website;
    data['progressStatus'] = this.progressStatus;
    data['rejectionReason'] = this.rejectionReason;
    return data;
  }
}
