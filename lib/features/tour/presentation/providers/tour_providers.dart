import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/mock_tour_repository.dart';
import '../../domain/repositories/tour_repository.dart';
import '../../domain/services/tour_service.dart';
import '../providers/tour_providers.dart';
import '../../../../features/preferences/presentation/providers/travel_preferences_provider.dart';
import '../../domain/models/tour.dart';

final tourRepositoryProvider = Provider<BaseTourRepository>((ref) {
  return MockTourRepository();
});

final tourServiceProvider = Provider<TourService>((ref) {
  final repository = ref.watch(tourRepositoryProvider);
  return TourService(repository);
});

final recommendationsProvider = FutureProvider<List<Tour>>((ref) async {
  final service = ref.watch(tourServiceProvider);
  final preferences = ref.watch(travelPreferencesProvider);
  return service.getRecommendations(preferences);
});
