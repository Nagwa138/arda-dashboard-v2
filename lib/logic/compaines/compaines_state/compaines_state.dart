abstract class CompaniesState {}

class HomeInatialState extends CompaniesState {}

class PickDateBlocLoading extends CompaniesState {}

class PickDateBlocSSuccessfulState extends CompaniesState {}

class SuccessfulImage extends CompaniesState {}

class ErrorImage extends CompaniesState {}

class changeBackGround extends CompaniesState {}

class ChooseGovernment extends CompaniesState {}

class ChooseProfits extends CompaniesState {}

class ChoseCompanyServices extends CompaniesState {}

class SelectApplicationServicesSuccessful extends CompaniesState {}

class ChangeContry extends CompaniesState {}

class ChangeStatusLoaded extends CompaniesState {}

class EndStartChooseMonth extends CompaniesState {}

class PickDateChangeStatusSSuccessfulState extends CompaniesState {}

class GetAllCompanyLoading extends CompaniesState {}

class GetAllCompanySuccessful extends CompaniesState {}

class ChangeProfitLoading extends CompaniesState {}

class SendNotificationLoading extends CompaniesState {}

class SendNotificationSuccessful extends CompaniesState {}

class SendNotificationError extends CompaniesState {
  final String error;

  SendNotificationError(this.error);
}

class ChangeProfitSuccessful extends CompaniesState {}

class ChangeProfitError extends CompaniesState {
  final String error;

  ChangeProfitError(this.error);
}

class GetAllCompanyError extends CompaniesState {
  final String error;

  GetAllCompanyError(this.error);
}

///////////////////UnRestrict////////////////////
class ChangeStatusUnRestrictLoading extends CompaniesState {}

class ChangeStatusUnRestrictSuccessful extends CompaniesState {}

class ChangeStatusUnRestrictError extends CompaniesState {
  final String error;

  ChangeStatusUnRestrictError(this.error);
}
///////////////////Delete////////////////////

class ChangeStatusDeleteError extends CompaniesState {
  final String error;

  ChangeStatusDeleteError(this.error);
}

class ChangeStatusDeleteSuccessful extends CompaniesState {}

class ChangeStatusDeleteLoading extends CompaniesState {}

///////////////////Active////////////////////

class ChangeStatusActiveError extends CompaniesState {
  final String error;

  ChangeStatusActiveError(this.error);
}

class ChangeStatusActiveLoading extends CompaniesState {}

class ChangeStatusActiveSuccessful extends CompaniesState {}

///////////////////Rejected////////////////////

class ChangeStatusRejectedLoading extends CompaniesState {}

class ChangeStatusRejectedSuccessful extends CompaniesState {}

class ChangeStatusRejectedError extends CompaniesState {
  final String error;

  ChangeStatusRejectedError(this.error);
}

///////////////////////////////////////////

class GetServices extends CompaniesState {}

class GetGovernMent extends CompaniesState {}

class GetCompanyDetailsError extends CompaniesState {
  final String error;

  GetCompanyDetailsError(this.error);
}

class GetCompanyDetailsInsideLoading extends CompaniesState {}

class GetCompanyDetailsInsideSuccessful extends CompaniesState {}

class GetCompanyDetailsInsideError extends CompaniesState {
  final String error;

  GetCompanyDetailsInsideError(this.error);
}

class GetInsightCompainesSuccessful extends CompaniesState {}

class GetInsightCompainesLoading extends CompaniesState {}

class GetInsightCompainesError extends CompaniesState {
  final String error;

  GetInsightCompainesError(this.error);
}

class GetCompanyDetailsSuccessful extends CompaniesState {}

class GetCompanyDetailsLoading extends CompaniesState {}

class ScrollSusccessfulLeft extends CompaniesState {}

class ScrollSusccessfulRigth extends CompaniesState {}
