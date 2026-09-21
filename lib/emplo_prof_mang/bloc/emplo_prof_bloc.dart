import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../emplo_prof_model/emplo_prof_model.dart';
import '../emplo_prof_service/emplo_prof_cont.dart';

part 'emplo_prof_event.dart';
part 'emplo_prof_state.dart';
part 'emplo_prof_bloc.freezed.dart';

class EmploProfBloc extends Bloc<EmploProfEvent, EmploProfState> {
  EmploProfBloc() : super(const EmploProfState.initial()) {
    on<EmploProfEvent>((event, emit) async {
      if (event is _EmployeeProMan) {
        emit(const EmploProfState.loading());

        try {
          final response = await employeeProMan(
            employeeId: event.employeeId,
            name: event.name,
            password: event.password,
            phone: event.phone,
            email: event.email,
            image: event.image
          );
        emit(EmploProfState.success(response: response));
        } catch (e) {
           emit(EmploProfState.error(message:e.toString() ));
        }
      }
    });
  }
}
