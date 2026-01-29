import 'package:flutter/material.dart';

extension MediaWidgetHeightPercentage on MediaQueryData {
  double heightPercentageOf(int percentage) {
    final deviceHeight = size.height;
    return (deviceHeight - (viewPadding.top + viewPadding.bottom)) *
        (((percentage / deviceHeight) * 100) / 100);
  }

  double widthPercentageOf(int percentage) {
    final deviceWidth = size.width;
    return (deviceWidth - (viewPadding.left + viewPadding.right)) *
        (((percentage / deviceWidth) * 100) / 100);
  }

  double paddingPercentageOf(double desiredPadding) {
    // final totalPadding = viewPadding.horizontal + viewPadding.vertical;
    // return (totalPadding * percentage) / 100;
    final screenWidth = size.width;
    if (screenWidth >= 1024) {
      // For larger screens (tablets, desktop, etc.)
      return desiredPadding;
    } else if (screenWidth >= 600) {
      // For medium-sized screens (large phones, smaller tablets)
      return desiredPadding * 0.8; // Adjust the factor as needed
    } else {
      // For smaller screens (phones)
      return desiredPadding * 0.6; // Adjust the factor as needed
    }
  }
}
