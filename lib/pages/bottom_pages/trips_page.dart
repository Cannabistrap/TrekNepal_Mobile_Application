import 'package:material_ui/material_ui.dart';

import '../../models/trip.dart';
import '../../theme/theme_data.dart';

class TripsPage extends StatelessWidget {
  const TripsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Text('My trips', style: text.headlineMedium),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              itemCount: dummyTrips.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, index) =>
                  _TripCard(trip: dummyTrips[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class _TripCard extends StatelessWidget {
  final Trip trip;

  const _TripCard({required this.trip});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gray block: replace with the trek cover photo later.
          Container(
            height: 90,
            width: double.infinity,
            color: AppColors.soft,
            child: const Icon(Icons.terrain, size: 40, color: AppColors.navy),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(trip.name, style: text.titleMedium)),
                    _StatusChip(trip: trip),
                  ],
                ),
                const SizedBox(height: 2),
                Text(trip.dates, style: text.bodySmall),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _Info(label: 'Days', value: '${trip.days}'),
                    _Info(label: 'Distance', value: trip.distance),
                    _Info(label: 'Climb', value: trip.ascent),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final String label;
  final String value;

  const _Info({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: text.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          Text(label, style: text.bodySmall),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final Trip trip;

  const _StatusChip({required this.trip});

  @override
  Widget build(BuildContext context) {
    Color background;
    Color foreground;

    switch (trip.status) {
      case TripStatus.inProgress:
        background = AppColors.orangeLight;
        foreground = const Color(0xFF9A5416);
        break;
      case TripStatus.completed:
        background = AppColors.greenLight;
        foreground = const Color(0xFF2D6046);
        break;
      case TripStatus.planned:
        background = AppColors.soft;
        foreground = AppColors.navy;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      color: background,
      child: Text(
        trip.statusLabel,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: foreground,
          fontFamily: kFontFamily,
        ),
      ),
    );
  }
}
