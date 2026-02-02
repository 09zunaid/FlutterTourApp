import '../../domain/models/tour.dart';
import '../../domain/repositories/tour_repository.dart';

class MockTourRepository implements BaseTourRepository {
  @override
  Future<List<Tour>> getTours() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    return [
      // Paris Tours
      const Tour(
        id: 'p1',
        title: 'Eiffel Tower Summit Tour',
        price: 150,
        category: 'History',
        rating: 4.8,
        imageUrl: 'https://images.unsplash.com/photo-1511739001486-6bfe10ce785f?auto=format&fit=crop&w=800',
        location: 'Paris, France',
      ),
      const Tour(
        id: 'p2',
        title: 'Louvre Museum Guided Walk',
        price: 120,
        category: 'History',
        rating: 4.9,
        imageUrl: 'https://images.unsplash.com/photo-1543349689-9a4d426bee87?auto=format&fit=crop&w=800',
        location: 'Paris, France',
      ),
      const Tour(
        id: 'p3',
        title: 'Seine River Dinner Cruise',
        price: 200,
        category: 'Relaxation',
        rating: 4.7,
        imageUrl: 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=800',
        location: 'Paris, France',
      ),
      const Tour(
        id: 'p4',
        title: 'Montmartre Food Tasting',
        price: 90,
        category: 'Food',
        rating: 4.6,
        imageUrl: 'https://images.unsplash.com/photo-1550110811-ad9e236531eb?auto=format&fit=crop&w=800',
        location: 'Paris, France',
      ),
      const Tour(
        id: 'p5',
        title: 'Hot Air Balloon over Versailles',
        price: 450,
        category: 'Adventure',
        rating: 4.9,
        imageUrl: 'https://images.unsplash.com/photo-1533923156502-be31530547c4?auto=format&fit=crop&w=800',
        location: 'Paris, France',
      ),
      // Tokyo Tours
      const Tour(
        id: 't1',
        title: 'Shinjuku Neon Night Tour',
        price: 80,
        category: 'Adventure',
        rating: 4.5,
        imageUrl: 'https://images.unsplash.com/photo-1503899036084-c55cdd92da26?auto=format&fit=crop&w=800',
        location: 'Tokyo, Japan',
      ),
      const Tour(
        id: 't2',
        title: 'Tsukiji Fish Market Breakfast',
        price: 110,
        category: 'Food',
        rating: 4.8,
        imageUrl: 'https://images.unsplash.com/photo-1540959733332-e94e270b2d42?auto=format&fit=crop&w=800',
        location: 'Tokyo, Japan',
      ),
      const Tour(
        id: 't3',
        title: 'Senso-ji Temple History Path',
        price: 50,
        category: 'History',
        rating: 4.7,
        imageUrl: 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=800',
        location: 'Tokyo, Japan',
      ),
      const Tour(
        id: 't4',
        title: 'Mt. Fuji Day Trip & Onsen',
        price: 180,
        category: 'Relaxation',
        rating: 4.9,
        imageUrl: 'https://images.unsplash.com/photo-1490806678504-23a2420bbcba?auto=format&fit=crop&w=800',
        location: 'Tokyo, Japan',
      ),
      const Tour(
        id: 't5',
        title: 'Mario Kart Style Street Racing',
        price: 130,
        category: 'Adventure',
        rating: 4.4,
        imageUrl: 'https://images.unsplash.com/photo-1524413139049-a24c51c177fd?auto=format&fit=crop&w=800',
        location: 'Tokyo, Japan',
      ),
    ];
  }
}
