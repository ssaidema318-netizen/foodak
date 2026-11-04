import 'package:food_delivery/core/constants/breakpoints.dart';

class ResponsiveGrid {

  static int gridCount(double width) {

    if (width < AppBreakpoints.mobile) {
      return 2;
    }

    if (width < AppBreakpoints.tablet) {
      return 3;
    }

    return 4;
  }
}