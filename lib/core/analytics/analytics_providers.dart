import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import 'analytics_service.dart';

final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  return createAnalyticsService(ref.watch(appConfigProvider));
});
