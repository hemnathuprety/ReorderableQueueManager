import 'package:flutter/material.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/enums/task_status.dart';

import '../../domain/entities/audio_item.dart';

class AudioTile extends StatelessWidget {
  final AudioItem item;
  final int index;

  const AudioTile({super.key, required this.item, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        key: key,
        title: Text(item.title, style: Theme.of(context).textTheme.bodyLarge),
        subtitle: Text(
          item.status.name.toUpperCase(),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        trailing: const Icon(Icons.drag_handle, color: Colors.grey),
      ),
    );
  }
}
