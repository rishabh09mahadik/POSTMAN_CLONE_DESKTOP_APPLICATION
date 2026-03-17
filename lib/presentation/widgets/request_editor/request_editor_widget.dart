import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../application/providers/request_editor_provider.dart';
import '../../../application/providers/execution_provider.dart';
import '../../../domain/models/request_model.dart';
import '../common/key_value_table_widget.dart';
import 'tabs/body_editor_tab.dart';
import 'tabs/auth_editor_tab.dart';
import 'tabs/pre_request_editor_tab.dart';
import 'tabs/tests_editor_tab.dart';
import 'package:sharp_api_client/presentation/widgets/dialogs/save_request_dialog.dart';

class RequestEditorWidget extends ConsumerStatefulWidget {
  const RequestEditorWidget({super.key});

  @override
  ConsumerState<RequestEditorWidget> createState() => _RequestEditorWidgetState();
}

class _RequestEditorWidgetState extends ConsumerState<RequestEditorWidget> with SingleTickerProviderStateMixin {
  late final TextEditingController _urlController;
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _urlController = TextEditingController();
    _tabController = TabController(length: 6, vsync: this);
  }

  @override
  void dispose() {
    _urlController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final request = ref.watch(requestEditorProvider);
    final notifier = ref.read(requestEditorProvider.notifier);
    final isExecuting = ref.watch(requestExecutorProvider).isLoading;

    // Sync URL if changed externally (e.g. History load)
    if (_urlController.text != request.url) {
      _urlController.value = TextEditingValue(
        text: request.url,
        selection: _urlController.selection, // Attempt to preserve selection?
      );
    }

    return Container(
      color: Theme.of(context).colorScheme.surface,
      child: Column(
        children: [
          // URL Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                DropdownButton<HttpMethod>(
                  value: request.method,
                  underline: const SizedBox(),
                  items: HttpMethod.values.map((e) => DropdownMenuItem(
                    value: e,
                    child: Text(
                      e.name.toUpperCase(), 
                      style: TextStyle(fontWeight: FontWeight.bold, color: _getMethodColor(e)),
                    ),
                  )).toList(),
                  onChanged: (val) {
                    if (val != null) notifier.updateMethod(val);
                  },
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _urlController,
                    onChanged: notifier.updateUrl,
                    decoration: const InputDecoration(
                      hintText: "Enter request URL",
                      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: isExecuting ? null : () {
                    ref.read(requestExecutorProvider.notifier).execute(request);
                  },
                  icon: isExecuting 
                      ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) 
                      : const Icon(Icons.send),
                  label: const Text("Send"),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: () async {
                    final updated = await showDialog<RequestModel>(
                      context: context,
                      builder: (c) => SaveRequestDialog(currentRequest: request),
                    );
                    if (updated != null) {
                      // Update editor with saved state (name, collectionId)
                      // Ideally we reload entire request?
                      // For now, assume provider needs update to reflect name change immediately in UI if applicable
                      // But actually requestEditorProvider holds current state.
                      // We should update the name.
                      // notifier.loadRequest(updated) might be best.
                      notifier.loadRequest(updated);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Request Saved")));
                    }
                  },
                  child: const Text("Save"),
                )
              ],
            ),
          ),
          const Divider(height: 1),
          // Tabs
          TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: const [
              Tab(text: "Params"),
              Tab(text: "Headers"),
              Tab(text: "Body"),
              Tab(text: "Auth"),
              Tab(text: "Pre-request Script"),
              Tab(text: "Tests"),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Params Tab
                KeyValueTableWidget(
                  rows: request.params.map((e) => KeyValueRow(
                    key: e.key,
                    value: e.value,
                    isEnabled: e.isEnabled,
                    description: e.description,
                  )).toList(),
                  keyPlaceholder: "Query Param",
                  onRowAdded: () => notifier.addParam(),
                  onRowDeleted: (index) => notifier.removeParam(index),
                  onRowUpdated: (index, row) {
                     notifier.updateParam(index, RequestParamModel(
                       key: row.key,
                       value: row.value,
                       isEnabled: row.isEnabled,
                       description: row.description,
                     ));
                  },
                ),
                // Headers Tab
                KeyValueTableWidget(
          rows: request.headers.map((e) => KeyValueRow(
            key: e.key,
            value: e.value,
            isEnabled: e.isEnabled,
            description: e.description,
          )).toList(),
          keyPlaceholder: "Header",
          onRowAdded: () => notifier.addHeader(),
          onRowDeleted: (index) => notifier.removeHeader(index),
          onRowUpdated: (index, row) {
             notifier.updateHeader(index, RequestHeaderModel(
               key: row.key,
               value: row.value,
               isEnabled: row.isEnabled,
               description: row.description,
             ));
          },
        ),
                // Body Tab
                const BodyEditorTab(),
                // Auth Tab
                const AuthEditorTab(),
                const PreRequestEditorTab(),
                const TestsEditorTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

Color _getMethodColor(HttpMethod method) {
  switch (method) {
    case HttpMethod.get: return Colors.green;
    case HttpMethod.post: return Colors.orange;
    case HttpMethod.put: return Colors.blue;
    case HttpMethod.delete: return Colors.red;
    case HttpMethod.patch: return Colors.purple;
    default: return Colors.grey;
  }
}
}
