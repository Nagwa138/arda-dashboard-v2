class GetAllCustomTripModel {
  int? totalCount;
  int? skip;
  int? take;
  int? statusCode;
  String? message;
  List<Data>? data;

  GetAllCustomTripModel(
      {this.totalCount,
        this.skip,
        this.take,
        this.statusCode,
        this.message,
        this.data});

  GetAllCustomTripModel.fromJson(Map<String, dynamic> json) {
    totalCount = json['totalCount'];
    skip = json['skip'];
    take = json['take'];
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalCount'] = this.totalCount;
    data['skip'] = this.skip;
    data['take'] = this.take;
    data['statusCode'] = this.statusCode;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? id;
  String? tripName;
  String? superVisor;
  String? date;
  String? destination;
  int? noOfPersons;
  String? userName;
  bool? isActive;
  bool? deleted;

  Data(
      {this.id,
        this.tripName,
        this.superVisor,
        this.date,
        this.destination,
        this.noOfPersons,
        this.userName,
        this.isActive,
        this.deleted});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    tripName = json['tripName'];
    superVisor = json['superVisor'];
    date = json['date'];
    destination = json['destination'];
    noOfPersons = json['noOfPersons'];
    userName = json['userName'];
    isActive = json['isActive'];
    deleted = json['deleted'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['tripName'] = this.tripName;
    data['superVisor'] = this.superVisor;
    data['date'] = this.date;
    data['destination'] = this.destination;
    data['noOfPersons'] = this.noOfPersons;
    data['userName'] = this.userName;
    data['isActive'] = this.isActive;
    data['deleted'] = this.deleted;
    return data;
  }
}
