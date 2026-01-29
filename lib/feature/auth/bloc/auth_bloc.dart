import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/feature/auth/bloc/auth_event.dart';
import 'package:myapp/feature/auth/bloc/auth_state.dart';

// LoginBloc and Business Logic
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthLoginEvent>((event, emit) async {
      emit(AuthLoadingState());
      //call API here - As per Requirement - Harcoded
      await Future.delayed(const Duration(seconds: 5));
      bool validateCredential = checkUserInput();
      if (validateCredential) {
        // check Hard code Credentials is matches then emit Login Success
        emit(const AuthSuccessState(resultData: "Success"));
      } else {
        emit(AuthFailureState(message: "Something Went Wrong"));
      }
    });
  }

  bool checkUserInput() {
    return true;
  }
}
