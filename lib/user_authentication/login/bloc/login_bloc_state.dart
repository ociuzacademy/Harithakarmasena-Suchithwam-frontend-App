part of 'login_bloc.dart';

@freezed
class LoginBlocState with _$LoginBlocState {
  const factory LoginBlocState.initial() = _Initial;
  const factory LoginBlocState.loading() = _loading;
  const factory LoginBlocState.success({required EmployeeLoginModel response }) = _Success;
  const factory LoginBlocState.error({required String error}) = _Error;
  
  
  
}
