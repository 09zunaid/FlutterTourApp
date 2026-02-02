import 'package:flutter/material.dart';

enum Interest {
  adventure('Adventure'),
  history('History'),
  food('Food'),
  relaxation('Relaxation');

  final String label;
  const Interest(label) : label = label;
}

class TravelPreferences {
  final DateTimeRange? dateRange;
  final double budget;
  final List<Interest> interests;

  const TravelPreferences({
    this.dateRange,
    this.budget = 1000,
    this.interests = const [],
  });

  TravelPreferences copyWith({
    DateTimeRange? dateRange,
    double? budget,
    List<Interest>? interests,
  }) {
    return TravelPreferences(
      dateRange: dateRange ?? this.dateRange,
      budget: budget ?? this.budget,
      interests: interests ?? this.interests,
    );
  }
}
