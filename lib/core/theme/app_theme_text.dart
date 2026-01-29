import 'package:flutter/material.dart';
import 'package:myapp/core/theme/app_colors.dart';
import 'package:responsive_framework/responsive_framework.dart';

class AppThemeText {
  AppThemeText._();

  static AppThemeText get instance => AppThemeText._();

  _Heading get heading => _Heading();

  _Body get body => _Body();

  _Subheading get subheading => _Subheading();

  Color nonElitePrimaryOrWhite() => AppColors.primary;

  Color switchThumbColor() => AppColors.primary;

  Color white() => Colors.white;
}

///Heading text style declration
class _Heading {
  _Heading();
  _HeadingRegular get regular => _HeadingRegular();
}

class _HeadingRegular {
  _HeadingRegular();

  TextStyle semibold(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 28.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 28.0)],
    ).value,
    color: AppColors.primary,
    fontWeight: FontWeight.w600,
  );

  TextStyle medium(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 28.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 28.0)],
    ).value,
    fontWeight: FontWeight.w500,
  );
}

///Subheading text style declaration
class _Subheading {
  _Subheading();

  _SubheadingRegular get regular => _SubheadingRegular();
}

class _SubheadingRegular {
  _SubheadingRegular();

  TextStyle medium(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 20.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 20.0)],
    ).value,
    fontWeight: FontWeight.w500,
  );

  TextStyle semibold(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 18.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 18.0)],
    ).value,
    fontWeight: FontWeight.w600,
  );
}

///Body text style declration
class _Body {
  _Body();

  _BodyLarge get large => _BodyLarge();

  _BodyMedium get medium => _BodyMedium();

  _BodySmall get small => _BodySmall();

  TextStyle underlineSemiBold(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 16.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 16.0)],
    ).value,
    decoration: TextDecoration.underline,
    fontWeight: FontWeight.w500,
  );

  TextStyle underlineRegular(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 12.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 16.0)],
    ).value,
    fontWeight: FontWeight.w500,
    decoration: TextDecoration.underline,
  );
}

class _BodyLarge {
  _BodyLarge();

  TextStyle semibold(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 16.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 18.0)],
    ).value,
    fontWeight: FontWeight.w600,
  );

  TextStyle regular(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 16.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 18.0)],
    ).value,
    fontWeight: FontWeight.w400,
  );
}

class _BodyMedium {
  _BodyMedium();

  TextStyle regular(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 14.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 16.0)],
    ).value,
    fontWeight: FontWeight.w400,
  );

  TextStyle medium(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 14.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 16.0)],
    ).value,
    fontWeight: FontWeight.w500,
  );

  TextStyle semibold(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 14.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 16.0)],
    ).value,
    fontWeight: FontWeight.w600,
  );
}

class _BodySmall {
  _BodySmall();

  TextStyle semibold(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 12.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 14.0)],
    ).value,
    fontWeight: FontWeight.w600,
  );

  TextStyle bold(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 12.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 14.0)],
    ).value,
    fontWeight: FontWeight.w500,
  );

  TextStyle regular(BuildContext context) => TextStyle(
    fontSize: ResponsiveValue(
      context,
      defaultValue: 12.0,
      conditionalValues: [Condition.largerThan(name: MOBILE, value: 14.0)],
    ).value,
    fontWeight: FontWeight.w400,
  );
}
