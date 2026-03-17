import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../application/providers/history_provider.dart';
import '../../../application/providers/request_editor_provider.dart'; // To load on tap (future)
import '../../../domain/models/request_model.dart'; // For HttpMethod helper if needed

class HistoryListWidget extends ConsumerWidget {
  const HistoryListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(historyStreamProvider);

    return historyAsync.when(
      data: (history) {
        if (history.isEmpty) {
          return const Center(child: Text("No history yet"));
        }
        return ListView.separated(
          itemCount: history.length,
          separatorBuilder: (c, i) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final entry = history[index];
            return ListTile(
              dense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
              title: Row(
                children: [
                  Text(
                    entry.method,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: _getMethodColor(entry.method),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      entry.url,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
              subtitle: Row(
                children: [
                   Text(
                    "${entry.statusCode}",
                    style: TextStyle(
                      color: entry.statusCode >= 200 && entry.statusCode < 300 ? Colors.green : Colors.red,
                      fontWeight: FontWeight.w600,
                      fontSize: 11
                    ),
                  ),
                  const SizedBox(width: 8),
                   Text(
                    "${entry.durationMs}ms",
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                  const Spacer(),
                  Text(
                    DateFormat('HH:mm:ss').format(entry.timestamp),
                    style: const TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ],
              ),
              onTap: () {
                // TODO: Load into editor
              },
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text("Error: $err")),
    );
  }

  Color _getMethodColor(String method) {
    switch (method.toUpperCase()) {
      case 'GET': return Colors.green;
      case 'POST': return Colors.orange;
      case 'PUT': return Colors.blue;
      case 'DELETE': return Colors.red;
      case 'PATCH': return Colors.purple;
      default: return Colors.grey;
    }
  }
}
