part of 'emplo_prof_bloc.dart';

@freezed
class EmploProfState with _$EmploProfState {
  const factory EmploProfState.initial() = _Initial;
  const factory EmploProfState.loading() = _Loading;
  const factory EmploProfState.success({required EmployeeprofManage response}) = _Success;
  const factory EmploProfState.error({required String message}) = _Error;


 
  
}
