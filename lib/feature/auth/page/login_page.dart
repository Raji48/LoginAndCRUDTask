import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/feature/auth/bloc/auth_bloc.dart';
import 'package:myapp/feature/auth/page/login_view.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthBloc(),
      child: PopScope(canPop: false, child: Scaffold(body: LoginView())),
    );
  }
}
