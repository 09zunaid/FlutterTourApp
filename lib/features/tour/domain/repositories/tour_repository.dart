import '../models/tour.dart';

abstract class BaseTourRepository {
  Future<List<Tour>> getTours();
}
