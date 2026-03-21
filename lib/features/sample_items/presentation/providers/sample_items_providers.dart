import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/network_providers.dart';
import '../../../../core/storage/app_preferences.dart';
import '../../data/data_sources/dio_sample_items_remote_data_source.dart';
import '../../data/data_sources/sample_items_local_data_source.dart';
import '../../data/data_sources/sample_items_remote_data_source.dart';
import '../../data/data_sources/shared_prefs_sample_items_local_data_source.dart';
import '../../data/repositories/sample_items_repository_impl.dart';
import '../../domain/repositories/sample_items_repository.dart';
import '../../domain/use_cases/get_sample_items.dart';
import '../../domain/use_cases/refresh_sample_items.dart';

final sampleItemsRemoteDataSourceProvider =
    Provider<SampleItemsRemoteDataSource>((ref) {
      return DioSampleItemsRemoteDataSource(ref.watch(apiClientProvider));
    });

final sampleItemsLocalDataSourceProvider = Provider<SampleItemsLocalDataSource>(
  (ref) {
    return SharedPrefsSampleItemsLocalDataSource(
      ref.watch(appPreferencesProvider),
    );
  },
);

final sampleItemsRepositoryProvider = Provider<SampleItemsRepository>((ref) {
  return SampleItemsRepositoryImpl(
    remoteDataSource: ref.watch(sampleItemsRemoteDataSourceProvider),
    localDataSource: ref.watch(sampleItemsLocalDataSourceProvider),
    preferences: ref.watch(appPreferencesProvider),
  );
});

final getSampleItemsUseCaseProvider = Provider<GetSampleItemsUseCase>((ref) {
  return GetSampleItemsUseCase(ref.watch(sampleItemsRepositoryProvider));
});

final refreshSampleItemsUseCaseProvider = Provider<RefreshSampleItemsUseCase>((
  ref,
) {
  return RefreshSampleItemsUseCase(ref.watch(sampleItemsRepositoryProvider));
});
