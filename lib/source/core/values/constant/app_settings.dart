import 'dart:io';

import 'package:flutter/material.dart';

class AppSettings {
  static String? token = '';
  static bool isSkipped = false;
  static const int scanDelay = 15;
  static final navigatorKey = GlobalKey<NavigatorState>();
  static int fileSendBytesSize = Platform.isIOS ? 20 : 450;

  /// Constant code
  static const int code_1 = -1;
  static const int code200 = 200;
  static const int code400 = 400;
  static const int code401 = 401;
  static const int code403 = 403;
  static const int code404 = 404;
  static const int code409 = 409;
  static const int code500 = 500;
  static const int code503 = 503;
  static const int code601 = 601;
  static const int code602 = 602;
  static const int code603 = 603;
  static const int code604 = 604;
  static const int code605 = 605;
}
