import 'package:aira/counter/counter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Singletons {
  static List<BlocProvider> registerCubits() => [
        BlocProvider<CounterCubit>(
          create: (context) => CounterCubit(),
        ),
      ];
}
