import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/core/resources/strings.dart';
import 'package:myapp/feature/auth/bloc/auth_bloc.dart';
import 'package:myapp/feature/auth/bloc/auth_event.dart';
import 'package:myapp/feature/auth/bloc/auth_state.dart';
import 'package:myapp/feature/home/page/task_page.dart';
import 'package:myapp/feature/widgets/email_text_field.dart';
import 'package:myapp/feature/widgets/password_text_field.dart';
import 'package:myapp/core/theme/app_colors.dart';

class LoginView extends StatelessWidget {
  LoginView({Key? key}) : super(key: key);
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode pwdFocusNode = FocusNode();
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final AuthBloc authBloc = AuthBloc();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccessState) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const TaskPage()),
          );
        }

        if (state is AuthFailureState) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        return buildLoginViewWidget(state, context);
      },
    );
  }

  buildLoginViewWidget(state, context) {
    return SafeArea(
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [_fields(context), loginButton(context)],
              ),
            ),
          ),
          if (state is AuthLoadingState)
            const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }

  // ignore: unused_element
  Widget _fields(BuildContext context) => Form(
    key: loginFormKey,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 70),
        Text(
          AppStrings.welcome,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
          textAlign: TextAlign.start,
        ),
        SizedBox(height: 24),
        Text(
          AppStrings.loginToContinue,
          style: TextStyle(fontSize: 20, color: AppColors.primary),
          textAlign: TextAlign.start,
        ),
        SizedBox(height: 24),
        UsernameField(
          userNameController: _emailController,
          emailFocusNode: emailFocusNode,
          pwdFocusNode: pwdFocusNode,
          hintText: "Email ",
        ),

        SizedBox(height: 24),
        PasswordField(
          passwordController: _passwordController,
          pwdFocusNode: pwdFocusNode,
          nextFocusNode: null,
          hintText: "Password",
        ),
        SizedBox(height: 34),
      ],
    ),
  );

  Widget loginButton(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
          backgroundColor: AppColors.primary,
        ),
        onPressed: () {
          Map<String, dynamic> body = {
            "email": _emailController.text,
            "password": _passwordController.text,
          };

          final form = loginFormKey.currentState;
          if (form!.validate()) {
            context.read<AuthBloc>().add(AuthLoginEvent(body));
            AuthBloc().add(AuthLoginEvent(body));
          }
        },

        child: Text(
          AppStrings.login,
          style: TextStyle(color: AppColors.textWhite, fontSize: 20),
        ),
      ),
    );
  }
}
