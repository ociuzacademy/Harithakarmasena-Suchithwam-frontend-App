part of 'emplo_view_wasdetails_bloc.dart';

@freezed
class EmploViewWasdetailsEvent with _$EmploViewWasdetailsEvent {
  const factory EmploViewWasdetailsEvent.started() = _Started;
  const factory EmploViewWasdetailsEvent.emplUserViewwastDet(
    {
      required String id,
       required String name,
        required String address,
        required String ward,
        required String phone,
        required String location,
        required String date,
        required String time,
        required String category,
        required String kilo,
        required String totalPrice,
        required String paymentStatus,
        required String cashStatus,
        required String emploId,
        required String wardNo,


    }
  ) = _EmplUserwastDet;
  
}
 