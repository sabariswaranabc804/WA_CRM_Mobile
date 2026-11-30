import 'package:flutter/material.dart';

/// Global key to enable navigation from background interceptors (e.g. session expiration).
final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();
