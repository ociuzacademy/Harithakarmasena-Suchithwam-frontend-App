import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:suchithvam_app/user_authentication/login/login_service/login_controller.dart';

import '../login_model/login_model.dart';

part 'login_bloc_event.dart';
part 'login_bloc_state.dart';
part 'login_bloc.freezed.dart';

class LoginBloc extends Bloc<LoginBlocEvent, LoginBlocState> {
  LoginBloc() : super(const _Initial()) {
    on<LoginBlocEvent>((event, emit) async {
      if (event is _EmploayeeLogin) {
        emit(const LoginBlocState.loading());
        try {
          final response = await emploayeeLogin(
            role: event.role,
            employeeId: event.employeeId,
            password: event.password,
            id: event.id
              );
          emit(LoginBlocState.success(response: response));
        } catch (e) {
           emit(LoginBlocState.error(error: e.toString()));
        }
      }
    });
  }
}
