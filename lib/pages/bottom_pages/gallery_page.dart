import 'package:material_ui/material_ui.dart';

import '../../models/moment.dart';
import '../../theme/theme_data.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
            child: Text('Gallery', style: text.headlineMedium),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Text(
              'Photos, notes and voice memos from your trek',
              style: text.bodySmall,
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              itemCount: dummyMoments.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) =>
                  _MomentTile(moment: dummyMoments[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class _MomentTile extends StatelessWidget {
  final Moment moment;

  const _MomentTile({required this.moment});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    // The gray tile stands in for the real photo.
    return Container(
      color: AppColors.soft,
      child: Stack(
        children: [
          Center(child: Icon(moment.icon, size: 38, color: AppColors.navy)),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    moment.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodySmall?.copyWith(
                      color: AppColors.navy,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Day ${moment.day}, ${moment.altitude}',
                    style: text.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
