import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../model/emplo_model.dart';
import '../service/emplo_profile_con.dart';

part 'profileman_event.dart';
part 'profileman_state.dart';
part 'profileman_bloc.freezed.dart';

class ProfilemanBloc extends Bloc<ProfilemanEvent, ProfilemanState> {
  ProfilemanBloc() : super(const _Initial()) {
    on<ProfilemanEvent>((event, emit) async {
      if (event is _EmployeeProfile) {
        emit(const ProfilemanState.loading());
        try {
          final response = await employeeProfile(
              name: event.name,
              email: event.email,
              phone: event.phone,
              password: event.password,
              image: event.image,
             );
          emit(ProfilemanState.success(response: response));
        } catch (e) {
          emit(ProfilemanState.error(error: e.toString()));
        }
      }
    });
  }
}
