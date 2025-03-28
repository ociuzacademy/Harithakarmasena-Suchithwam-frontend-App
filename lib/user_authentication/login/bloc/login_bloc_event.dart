part of 'login_bloc.dart';

@freezed
class LoginBlocEvent with _$LoginBlocEvent {
  const factory LoginBlocEvent.started() = _Started;
  const factory LoginBlocEvent.emploayeeLogin(
    { required String role,
      required String employeeId,
      required String password,
      required String id
    }
  ) = _EmploayeeLogin;
  
}