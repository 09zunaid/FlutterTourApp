import '../../../../features/preferences/domain/models/travel_preferences.dart';
import '../models/tour.dart';
import '../repositories/tour_repository.dart';

class TourService {
  final BaseTourRepository _repository;

  TourService(this._repository);

  Future<List<Tour>> getRecommendations(TravelPreferences preferences) async {
    final allTours = await _repository.getTours();
    
    // Filter by budget
    var filtered = allTours.where((tour) => tour.price <= preferences.budget).toList();
    
    // Filter/Sort by interests
    if (preferences.interests.isNotEmpty) {
      final interestLabels = preferences.interests.map((i) => i.label).toList();
      filtered = filtered.where((tour) => interestLabels.contains(tour.category)).toList();
    }
    
    // Simple sort by rating
    filtered.sort((a, b) => b.rating.compareTo(a.rating));
    
    return filtered;
  }
}
