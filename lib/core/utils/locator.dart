import 'package:aira/core/core.dart';
import 'package:get_it/get_it.dart';

final GetIt locator = GetIt.instance;

void setUpLocator() {
  locator.registerSingleton<HiveService>(
    HiveServiceImplementation(),
  );
}
