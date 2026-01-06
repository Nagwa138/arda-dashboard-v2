// ignore_for_file: prefer_interpolation_to_compose_strings

class EndPoint {
  // static const String baseUrl = 'https://sinoo.site';
    static const String baseUrl = 'https://asarsolution.runasp.net';

  static const String apiUrl = '$baseUrl/api/';

  //////////////////////////////////////////////////////////////////////////////////////////////////

  static String register = "${apiUrl}Admins/register";
  static String login = apiUrl + "Accounts/login";
  static String uploadImage = apiUrl + "Accomodation/Accomodation/UploadImage";

  static String addBlog = apiUrl + "Blogs";
  static String addActivity = apiUrl + "Activities/AddActivity";
  static String updateBlog = apiUrl + "Blogs?Id=";
  static String changeStatus = apiUrl + "Blogs/ChangeStatus?Id=";

  static String getGoverMent = apiUrl + "Governments";
  static String getCompanyActivity =
      apiUrl + "Companies/GetActivityCompaniesforSelect";
  static String getCompanyProduct =
      apiUrl + "Companies/GetProductCompaniesforSelect";
  static String getCompanyTrips =
      apiUrl + "Companies/GetTripCompaniesforSelect";
  static String getServicesCompany = apiUrl + "ApplicationServices";
  static String getCategory = apiUrl + "Product/Product/GetAllProductCategory";

  static String accomandtionType = apiUrl + "AccomodationType/Types";

  static String changeStatusAccepted =
      apiUrl + "Companies/AcceptService?ServiceId=";
  static String changeStatusRejected =
      apiUrl + "Companies/RejectService?ServiceId=";
  // static String activeTrips = apiUrl + "AdminTrips/ActiveAndInActiveTrip?id=";
  // static String deleteTrips = apiUrl + "AdminTrips/DeleteTrip?id=";
  static String addTrips = apiUrl + "AdminTrips/AddCompanyTrip";
}
