import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/models/travel_preferences.dart';

class TravelPreferencesNotifier extends StateNotifier<TravelPreferences> {
  TravelPreferencesNotifier() : super(const TravelPreferences());

  void updateDateRange(DateTimeRange? range) {
    state = state.copyWith(dateRange: range);
  }

  void updateBudget(double budget) {
    state = state.copyWith(budget: budget);
  }

  void toggleInterest(Interest interest) {
    final interests = List<Interest>.from(state.interests);
    if (interests.contains(interest)) {
      interests.remove(interest);
    } else {
      interests.add(interest);
    }
    state = state.copyWith(interests: interests);
  }
}

final travelPreferencesProvider =
    StateNotifierProvider<TravelPreferencesNotifier, TravelPreferences>((ref) {
  return TravelPreferencesNotifier();
});
