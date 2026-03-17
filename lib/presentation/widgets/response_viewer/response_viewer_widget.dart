import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../application/providers/execution_provider.dart';

class ResponseViewerWidget extends ConsumerWidget {
  const ResponseViewerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final response = ref.watch(lastResponseProvider);
    final isExecuting = ref.watch(requestExecutorProvider).isLoading;
    final error = ref.watch(requestExecutorProvider).error;

    if (isExecuting) {
      return const Center(child: CircularProgressIndicator());
    }

    if (error != null) {
      return Center(child: Text("Error: $error", style: TextStyle(color: Theme.of(context).colorScheme.error)));
    }

    if (response == null) {
      return const Center(child: Text("Send a request to see the response", style: TextStyle(color: Colors.grey)));
    }

    return Column(
      children: [
        // Status Bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Theme.of(context).dividerColor)),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Text(
                  "${response.statusCode} ${response.statusMessage}",
                  style: TextStyle(
                    color: response.statusCode >= 200 && response.statusCode < 300 ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 20),
                Text("Time: ${response.timeMs} ms"),
                const SizedBox(width: 20),
                Text("Size: ${_formatBytes(response.sizeBytes)}"),
                const SizedBox(width: 20), // Replaced Spacer
                IconButton(
                  icon: const Icon(Icons.copy, size: 18),
                  tooltip: "Copy Body",
                  onPressed: () {
                     Clipboard.setData(ClipboardData(text: response.body.toString()));
                  },
                ),
              ],
            ),
          ),
        ),
        // Tabs
        Expanded(
          child: DefaultTabController(
            length: 4,
            child: Column(
              children: [
                 const TabBar(
                   isScrollable: true,
                   tabAlignment: TabAlignment.start,
                   tabs: [
                     Tab(text: "Body"),
                     Tab(text: "Headers"),
                     Tab(text: "Cookies"),
                     Tab(text: "Test Results"),
                   ],
                 ),
                 Expanded(
                   child: TabBarView(
                     children: [
                       // Body
                       SingleChildScrollView(
                         padding: const EdgeInsets.all(16),
                         child: SelectableText(
                          response.body.toString(), 
                          style: const TextStyle(fontFamily: 'monospace'),
                         ),
                       ),
                       // Headers
                       ListView.builder(
                         padding: const EdgeInsets.all(8),
                         itemCount: response.headers.length,
                         itemBuilder: (ctx, i) {
                           final key = response.headers.keys.elementAt(i);
                           final val = response.headers[key]?.join(', ') ?? '';
                           return ListTile(
                             title: Text(key, style: const TextStyle(fontWeight: FontWeight.bold)),
                             subtitle: SelectableText(val),
                             dense: true,
                           );
                         },
                       ),
                       // Cookies
                       const Center(child: Text("No cookies")),
                        // Tests
                        if (response.testResults.isEmpty)
                          const Center(child: Text("No tests run"))
                        else
                          ListView.builder(
                            padding: const EdgeInsets.all(8),
                            itemCount: response.testResults.length,
                            itemBuilder: (context, index) {
                              final test = response.testResults[index];
                              return ListTile(
                                leading: Icon(
                                  test.passed ? Icons.check_circle : Icons.error,
                                  color: test.passed ? Colors.green : Colors.red,
                                ),
                                title: Text(test.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                                subtitle: test.message != null ? Text(test.message!, style: TextStyle(color: Theme.of(context).colorScheme.error)) : null,
                              );
                            },
                          ),
                     ],
                   ),
                 ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return "$bytes B";
    if (bytes < 1024 * 1024) return "${(bytes / 1024).toStringAsFixed(1)} KB";
    return "${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB";
  }
}
