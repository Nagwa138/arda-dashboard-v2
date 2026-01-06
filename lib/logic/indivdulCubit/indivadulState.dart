abstract class IndividualState {}

class HomeInatialState extends IndividualState {}

class PickDateBlocLoading extends IndividualState {}

class PickDateBlocSSuccessfulState extends IndividualState {}

class SuccessfulImage extends IndividualState {}

class ErrorImage extends IndividualState {}

class ChangeTransaction extends IndividualState {}

class changeBackGround extends IndividualState {}

class ChangeGender extends IndividualState {}

class ChoseTypeTripsLoadded extends IndividualState {}

class ChangeStatusLoaded extends IndividualState {}

class GetAllIndividualLoading extends IndividualState {}

class GetAllIndividualSuccessful extends IndividualState {}

class GetAllIndividualError extends IndividualState {
  final String error;

  GetAllIndividualError(this.error);
}

class AcceptIndividualLoading extends IndividualState {}

class AcceptIndividualSuccessful extends IndividualState {}

class AcceptIndividualError extends IndividualState {
  final String error;

  AcceptIndividualError(this.error);
}

class CancelIndividualLoading extends IndividualState {}

class CancelIndividualSuccessful extends IndividualState {}

class CancelIndividualError extends IndividualState {
  final String error;

  CancelIndividualError(this.error);
}

class GetIndividualDetailsLoading extends IndividualState {}

class ScrollSusccessfulLeft extends IndividualState {}

class ScrollSusccessfulRigth extends IndividualState {}

///
///
///
///
class GetTravellerLoading extends IndividualState {}

class GetTravellerSuccessful extends IndividualState {}

class GetTravellerError extends IndividualState {
  final String error;

  GetTravellerError(this.error);
}

class SendNotificationLoading extends IndividualState {}

class SendNotificationSuccessful extends IndividualState {}

class SendNotificationError extends IndividualState {
  final String error;

  SendNotificationError(this.error);
}

class GetIndividualDetailsSuccessful extends IndividualState {}

class GetIndividualDetailsError extends IndividualState {
  final String error;

  GetIndividualDetailsError(this.error);
}

///////////////////UnRestrict////////////////////
class ChangeStatusUnRestrictLoading extends IndividualState {}

class ChangeStatusUnRestrictSuccessful extends IndividualState {}

class ChangeStatusUnRestrictError extends IndividualState {
  final String error;

  ChangeStatusUnRestrictError(this.error);
}
///////////////////Delete////////////////////

class ChangeStatusDeleteError extends IndividualState {
  final String error;

  ChangeStatusDeleteError(this.error);
}

class ChangeStatusDeleteSuccessful extends IndividualState {}

class ChangeStatusDeleteLoading extends IndividualState {}

///////////////////Active////////////////////

class ChangeStatusActiveError extends IndividualState {
  final String error;

  ChangeStatusActiveError(this.error);
}

class ChangeStatusActiveLoading extends IndividualState {}

class ChangeStatusActiveSuccessful extends IndividualState {}

///////////////////Rejected////////////////////

class ChangeStatusRejectedLoading extends IndividualState {}

class ChangeStatusRejectedSuccessful extends IndividualState {}

class ChangeStatusRejectedError extends IndividualState {
  final String error;

  ChangeStatusRejectedError(this.error);
}

class PickDateChangeStatusSSuccessfulState extends IndividualState {}
