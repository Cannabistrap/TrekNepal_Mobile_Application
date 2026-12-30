enum TripStatus { inProgress, completed, planned }

class Trip {
  final String name;
  final String dates;
  final int days;
  final int currentDay; // 0 if the trek has not started
  final String distance;
  final String ascent;
  final TripStatus status;

  const Trip({
    required this.name,
    required this.dates,
    required this.days,
    required this.currentDay,
    required this.distance,
    required this.ascent,
    required this.status,
  });

  String get statusLabel {
    switch (status) {
      case TripStatus.inProgress:
        return 'In progress';
      case TripStatus.completed:
        return 'Completed';
      case TripStatus.planned:
        return 'Planned';
    }
  }
}

// Dummy data for now. Later this will come from the TrekNepal API.
const List<Trip> dummyTrips = [
  Trip(
    name: 'Annapurna Circuit',
    dates: 'Nov 3 to Nov 14, 2026',
    days: 12,
    currentDay: 5,
    distance: '160 km',
    ascent: '8,200 m',
    status: TripStatus.inProgress,
  ),
  Trip(
    name: 'Langtang Valley',
    dates: 'Mar 8 to Mar 14, 2026',
    days: 7,
    currentDay: 7,
    distance: '72 km',
    ascent: '3,900 m',
    status: TripStatus.completed,
  ),
  Trip(
    name: 'Everest Base Camp',
    dates: 'Apr 2027',
    days: 14,
    currentDay: 0,
    distance: '130 km',
    ascent: '6,000 m',
    status: TripStatus.planned,
  ),
];
