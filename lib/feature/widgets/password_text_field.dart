import 'package:flutter/material.dart';
import 'package:myapp/core/theme/app_colors.dart';
import 'package:myapp/core/utils/app_functions.dart';

class PasswordField extends StatelessWidget {
  const PasswordField({
    Key? key,
    required this.passwordController,
    required this.pwdFocusNode,
    this.nextFocusNode,
    required this.hintText,
    this.isAutoFocus = false,
  }) : super(key: key);

  final TextEditingController passwordController;
  final FocusNode pwdFocusNode;
  final FocusNode? nextFocusNode;
  final String hintText;
  final bool isAutoFocus;

  @override
  Widget build(BuildContext context) {
    final obscure = ValueNotifier<bool>(true);
    // This signup_widget is used for to show/hide the entered password
    return ValueListenableBuilder(
      valueListenable: obscure,
      builder: (context, _, __) => TextFormField(
        autofocus: isAutoFocus,
        // style: inputTextStyle,
        controller: passwordController,
        obscureText: obscure.value,
        decoration: pwdFieldDecoration(hintText, obscure, context),
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: (v) => Validators.validatePassword(v),
        focusNode: pwdFocusNode,
        onFieldSubmitted: (text) {
          var focusNode = Validators.validatePassword(text);
          if (focusNode == null) {
            FocusScope.of(context).requestFocus(nextFocusNode);
          } else {
            FocusScope.of(context).requestFocus(pwdFocusNode);
          }
        },
      ),
    );
  }
}

//Input decoration for password screen.
pwdFieldDecoration(
  String? hintText,
  ValueNotifier<bool> obscure,
  BuildContext context,
) {
  return InputDecoration(
    errorMaxLines: 4,
    isDense: true,
    hintText: hintText,
    contentPadding: const EdgeInsets.only(left: 05, top: 15, bottom: 15),
    prefix: const Padding(padding: EdgeInsets.only(left: 20)),
    hintStyle: TextStyle(color: AppColors.primary, fontSize: 18),
    enabledBorder: enabledFieldBorder,
    focusedBorder: focusedFieldBorder,
    errorBorder: errorFieldBorder,
    focusedErrorBorder: errorFieldBorder,
    suffixIcon: IconButton(
      key: const Key("obscureKey"),
      color: AppColors.primary,
      onPressed: () {
        obscure.value = !obscure.value;
      },
      icon: Icon(obscure.value ? Icons.visibility_off : Icons.visibility),
    ),
  );
}
