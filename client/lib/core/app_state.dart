import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Shared app state foundation; feature-specific immutable state/providers
/// should be introduced with each migrated feature.
final selectedTabProvider = StateProvider<int>((ref) => 0);
final apiBaseUrlProvider = Provider<String>((ref) => const String.fromEnvironment(
  'API_BASE_URL', defaultValue: 'http://10.0.2.2:8000/api/v1',
));
