part of 'profileman_bloc.dart';

@freezed
class ProfilemanState with _$ProfilemanState {
  const factory ProfilemanState.initial() = _Initial;
  const factory ProfilemanState.loading() = _loading;
  const factory ProfilemanState.updating() = _updating;
  const factory ProfilemanState.updated() = _updated;
  const factory ProfilemanState.error({required String error}) = _Error;
  const factory ProfilemanState.success({required EmployeeProfileModel response}) = _Success;
  
  
  
  
}
