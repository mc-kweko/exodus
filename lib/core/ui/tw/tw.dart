import 'package:flutter/widgets.dart';

class Tw {
  const Tw._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double x2l = 32;

  static BorderRadius get roundedLg => BorderRadius.circular(16);
  static BorderRadius get roundedXl => BorderRadius.circular(24);

  static const EdgeInsets pxLg = EdgeInsets.symmetric(horizontal: lg);
  static const EdgeInsets page = EdgeInsets.fromLTRB(lg, xl, lg, xl);
}
