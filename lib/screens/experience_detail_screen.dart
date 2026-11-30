import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    final thumbnailUrl = experience.thumbnail?.trim() ?? '';

    return Scaffold(
      appBar: AppBar(title: Text(experience.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (thumbnailUrl.isNotEmpty) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                thumbnailUrl,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 220,
                  alignment: Alignment.center,
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: const Icon(Icons.broken_image_outlined, size: 48),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
          Text(
            experience.title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          _DetailField(label: 'ID', value: experience.id ?? 'Not provided'),
          _DetailField(label: 'Description', value: experience.description),
          _DetailField(label: 'Category', value: experience.category),
          _DetailField(
            label: 'Category display',
            value: experience.categoryDisplay.isEmpty
                ? Experience.categoryChoices[experience.category] ??
                      experience.category
                : experience.categoryDisplay,
          ),
          _DetailField(
            label: 'Thumbnail URL',
            value: thumbnailUrl.isEmpty ? 'Not provided' : thumbnailUrl,
          ),
          _DetailField(
            label: 'Started at',
            value: experience.startedAt ?? 'Not provided',
          ),
          _DetailField(
            label: 'Ended at',
            value: experience.endedAt ?? 'Current',
          ),
          _DetailField(label: 'Star count', value: '${experience.starCount}'),
          _DetailField(
            label: 'Starred by you',
            value: experience.isStarred ? 'Yes' : 'No',
          ),
          _DetailField(
            label: 'Starred by names',
            value: experience.starredByNames.isEmpty
                ? 'None'
                : experience.starredByNames,
          ),
        ],
      ),
    );
  }
}

class _DetailField extends StatelessWidget {
  const _DetailField({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 4),
          SelectableText(value),
        ],
      ),
    );
  }
}
