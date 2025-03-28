part of 'emplo_view_wasdetails_bloc.dart';

@freezed
class EmploViewWasdetailsState with _$EmploViewWasdetailsState {
  const factory EmploViewWasdetailsState.initial() = _Initial;
  const factory EmploViewWasdetailsState.loading() = _Loading;
 const factory EmploViewWasdetailsState.success({required List<EmploViewWasteDetailsModel> response}) = _Success;
const factory EmploViewWasdetailsState.error({required String error}) = _Error;
  
  
  
}
