import 'package:material_ui/material_ui.dart';

import '../../models/moment.dart';
import '../../models/trip.dart';
import '../../theme/theme_data.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final trip = dummyTrips.first; // the trek that is in progress
    final recentMoments = dummyMoments.take(4).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'TrekNepal',
            style: text.titleMedium?.copyWith(color: AppColors.green),
          ),
          const SizedBox(height: 4),
          Text('Hello, Trekker', style: text.headlineMedium),
          const SizedBox(height: 2),
          Text(
            "Ready for today's trek?",
            style: text.bodyMedium?.copyWith(color: AppColors.muted),
          ),
          const SizedBox(height: 20),

          // Current trek card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Current trek', style: text.bodySmall),
                const SizedBox(height: 4),
                Text(trip.name, style: text.titleLarge),
                const SizedBox(height: 2),
                Text(
                  'Day ${trip.currentDay} of ${trip.days}',
                  style: text.bodyMedium,
                ),
                const SizedBox(height: 14),
                LinearProgressIndicator(
                  value: trip.currentDay / trip.days,
                  minHeight: 6,
                  color: AppColors.green,
                  backgroundColor: AppColors.soft,
                  borderRadius: BorderRadius.zero,
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () {},
                  child: Text('Continue day ${trip.currentDay}'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Stats grid (dummy numbers)
          Text('This trek so far', style: text.titleMedium),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 2.2,
            children: const [
              _StatTile(label: 'Distance', value: '58 km'),
              _StatTile(label: 'Climbed', value: '3,100 m'),
              _StatTile(label: 'Highest point', value: '3,540 m'),
              _StatTile(label: 'Moments', value: '14'),
            ],
          ),
          const SizedBox(height: 24),

          // Recent moments list
          Text('Recent moments', style: text.titleMedium),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: recentMoments.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) =>
                _MomentRow(moment: recentMoments[index]),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;

  const _StatTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: text.titleLarge),
          Text(label, style: text.bodySmall),
        ],
      ),
    );
  }
}

class _MomentRow extends StatelessWidget {
  final Moment moment;

  const _MomentRow({required this.moment});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            color: AppColors.greenLight,
            child: Icon(moment.icon, color: AppColors.green),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  moment.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(moment.subtitle, style: text.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(moment.time, style: text.bodySmall),
        ],
      ),
    );
  }
}
