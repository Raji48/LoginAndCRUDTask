import 'package:flutter/material.dart';
import 'package:myapp/core/theme/app_colors.dart';
import 'package:myapp/core/utils/app_functions.dart';
import 'package:myapp/core/utils/formatters.dart';

class UsernameField extends StatelessWidget {
  const UsernameField({
    super.key,
    required this.userNameController,
    required this.emailFocusNode,
    this.pwdFocusNode,
    this.isAutoFocus = false,
    this.hintText = '',
    this.readOnly,
  });

  final TextEditingController userNameController;
  final FocusNode emailFocusNode;
  final FocusNode? pwdFocusNode;
  final bool isAutoFocus;
  final String hintText;
  final bool? readOnly;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: isAutoFocus,
      controller: userNameController,
      maxLength: 50,
      keyboardType: TextInputType.emailAddress,
      inputFormatters: CommonInputFormatters().getEmailInputFormatters(),
      // style: inputTextStyle,
      decoration: InputDecoration(
        counterText: "",
        contentPadding: const EdgeInsets.only(left: 05, top: 15, bottom: 15),
        prefix: const Padding(padding: EdgeInsets.only(left: 20)),
        isDense: true,
        hintText: hintText,
        hintStyle: TextStyle(color: AppColors.primary, fontSize: 18),
        enabledBorder: enabledFieldBorder,
        focusedBorder: focusedFieldBorder,
        errorBorder: errorFieldBorder,
        focusedErrorBorder: errorFieldBorder,
      ),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (v) => Validators.validateEmail(v),
      focusNode: emailFocusNode,
      onFieldSubmitted: (text) {
        var focusNode = Validators.validateEmail(text);
        if (focusNode == null) {
          FocusScope.of(context).requestFocus(pwdFocusNode);
        } else {
          FocusScope.of(context).requestFocus(emailFocusNode);
        }
      },
    );
  }
}
