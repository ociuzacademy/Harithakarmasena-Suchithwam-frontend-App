part of 'emplo_prof_bloc.dart';

@freezed
class EmploProfEvent with _$EmploProfEvent {
  const factory EmploProfEvent.started() = _Started;
   const factory EmploProfEvent.employeeProMan({
   required String employeeId,
   required String name,
   required String email,
   required String phone,
   required String password,
   required String image,
   }) = _EmployeeProMan;
   
  
}