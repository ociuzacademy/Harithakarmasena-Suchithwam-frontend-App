import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../emplo_view_wasdetails_cont/emplo_view_wasdetails_cont.dart';
import '../model/emplo_view_wasdetails_model/emplo_view_wasdetails_model.dart';

part 'emplo_view_wasdetails_event.dart';
part 'emplo_view_wasdetails_state.dart';
part 'emplo_view_wasdetails_bloc.freezed.dart';

class EmploViewWasdetailsBloc
    extends Bloc<EmploViewWasdetailsEvent, EmploViewWasdetailsState> {
  EmploViewWasdetailsBloc() : super(const EmploViewWasdetailsState.initial()) {
    on<EmploViewWasdetailsEvent>((event, emit) async {
      if (event is _EmplUserwastDet) {
        emit(const EmploViewWasdetailsState.loading());

        try {
          final response = await emplUserViewwastDet(
              id: event.id,
              name: event.name,
              address: event.address,
              phone: event.phone,
              ward: event.ward,
              category: event.category,
              paymentStatus: event.paymentStatus,
              kilo: event.kilo,
              location: event.location,
              date: event.date,
              time: event.time,
              totalPrice: event.totalPrice,
              cashStatus: event.cashStatus,
              employeeId: event.emploId,
              wardNo: event.wardNo);
          emit(EmploViewWasdetailsState.success(response: response));
        } catch (e) {
          emit(EmploViewWasdetailsState.error(error: e.toString()));
        }
      }
    });
  }
}
