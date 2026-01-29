import 'package:flutter/services.dart';

class CommonInputFormatters {
  CommonInputFormatters._privateConstructor();

  static final CommonInputFormatters getInstance =
      CommonInputFormatters._privateConstructor();

  factory CommonInputFormatters() => getInstance;

  List<TextInputFormatter>? passwordInputFormatters() => [
    NoPrecedingSpacesFormatter(),
    FilteringTextInputFormatter.deny(RegExp('[ ]')), // No spaces allowed
    FilteringTextInputFormatter.deny(
      RegExp(r'[^\x00-\x7F]'),
    ), // Deny non-ASCII characters (e.g., emojis)
    LengthLimitingTextInputFormatter(32), // Max length 32 characters
  ];

  List<TextInputFormatter>? emailIDFormatter() => [
    FilteringTextInputFormatter.deny(RegExp(r'[^\w@+._-]')),
  ];
  List<TextInputFormatter>? getEmailInputFormatters() => [
    EmailInputFormatter(),
    LengthLimitingTextInputFormatter(45),
  ];
}

class NoPrecedingSpacesFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Check if the new value has a preceding space, and remove it if present
    if (newValue.text.startsWith(' ')) {
      return TextEditingValue(
        text: newValue.text.trimLeft(),
        selection: TextSelection.collapsed(
          offset: newValue.text.trimLeft().length,
        ),
      );
    }
    return newValue;
  }
}

class EmailInputFormatter extends TextInputFormatter {
  final RegExp _emailRegExp = RegExp(
    r"^[a-zA-Z0-9._%+-]*@?[a-zA-Z0-9.-]*\.?[a-zA-Z]*$",
  );
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty || _emailRegExp.hasMatch(newValue.text)) {
      return newValue;
    } else {
      return oldValue;
    }
  }
}
