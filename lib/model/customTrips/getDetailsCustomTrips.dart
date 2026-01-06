class GetdetailsCustomTripModel {
  int? statusCode;
  String? message;
  Data? data;

  GetdetailsCustomTripModel({this.statusCode, this.message, this.data});

  GetdetailsCustomTripModel.fromJson(Map<String, dynamic> json) {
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
  String? id;
  String? email;
  String? name;
  String? gender;
  bool? isActive;
  bool? isDeleted;
  String? destination;
  String? title;
  int? groupSize;
  String? description;

  Data(
      {this.tripType,
        this.id,
        this.email,
        this.name,
        this.gender,
        this.isActive,
        this.isDeleted,
        this.destination,
        this.title,
        this.groupSize,
        this.description});

  Data.fromJson(Map<String, dynamic> json) {
    tripType = json['tripType'];
    id = json['id'];
    email = json['email'];
    name = json['name'];
    gender = json['gender'];
    isActive = json['isActive'];
    isDeleted = json['isDeleted'];
    destination = json['destination'];
    title = json['title'];
    groupSize = json['groupSize'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['tripType'] = this.tripType;
    data['id'] = this.id;
    data['email'] = this.email;
    data['name'] = this.name;
    data['gender'] = this.gender;
    data['isActive'] = this.isActive;
    data['isDeleted'] = this.isDeleted;
    data['destination'] = this.destination;
    data['title'] = this.title;
    data['groupSize'] = this.groupSize;
    data['description'] = this.description;
    return data;
  }
}
