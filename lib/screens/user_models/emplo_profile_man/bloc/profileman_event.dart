part of 'profileman_bloc.dart';

@freezed
class ProfilemanEvent with _$ProfilemanEvent {
  const factory ProfilemanEvent.started() = _Started;
  const factory ProfilemanEvent.employeeProfile({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String image,
   

  }) = _EmployeeProfile;
  
}

