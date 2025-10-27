import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final GetIt locator = GetIt.instance;

void setUpLocator() {
  locator
    ..registerSingleton<HiveService>(
      HiveServiceImplementation(),
    )
    ..registerSingleton<AuthRepository>(
      AuthRepository(supabase: Supabase.instance.client),
    );
}
