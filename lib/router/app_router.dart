import 'package:aira/counter/counter.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static const String counterRoute = 'counter-route';

  static Route<String>? onGenerateRoute(RouteSettings settings) {
    // final args = settings.arguments;
    switch (settings.name) {
      case counterRoute:
        return MaterialPageRoute(
          builder: (context) => const CounterPage(),
        );
    }
    return null;
  }
}
