import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sharp_api_client/application/providers/request_editor_provider.dart';
import 'package:sharp_api_client/domain/models/request_model.dart';
import 'package:sharp_api_client/presentation/widgets/common/key_value_table_widget.dart';

class BodyEditorTab extends ConsumerWidget {
  const BodyEditorTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final request = ref.watch(requestEditorProvider);
    final notifier = ref.read(requestEditorProvider.notifier);

    return Column(
      children: [
        // Body Type Selector
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Theme.of(context).dividerColor)),
          ),
          child: Row(
            children: [
              const Text("Content Type: ", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              DropdownButton<BodyType>(
                value: request.bodyType,
                underline: const SizedBox(),
                isDense: true,
                items: BodyType.values.map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(_formatBodyType(e)),
                )).toList(),
                onChanged: (val) {
                  if (val != null) notifier.updateBodyType(val);
                },
              ),
            ],
          ),
        ),
        
        // Editor Content
        Expanded(
          child: _buildContent(context, request, notifier),
        ),
      ],
    );
  }

  Widget _buildContent(BuildContext context, RequestModel request, RequestEditor notifier) {
    switch (request.bodyType) {
      case BodyType.none:
        return const Center(
          child: Text("No Body", style: TextStyle(color: Colors.grey)),
        );
      
      case BodyType.json:
      case BodyType.text:
      case BodyType.xml:
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: TextEditingController(text: request.bodyContent)
              ..selection = TextSelection.fromPosition(TextPosition(offset: (request.bodyContent?.length ?? 0))),
            maxLines: null,
            expands: true,
            textAlignVertical: TextAlignVertical.top,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: "Enter content here...",
            ),
            style: const TextStyle(fontFamily: 'Consolas', fontSize: 13),
            onChanged: notifier.updateBodyContent,
          ),
        );

      case BodyType.formData:
        return KeyValueTableWidget(
          rows: request.formData.map((e) => KeyValueRow(
            key: e.key,
            value: e.value, // TODO: Handle File inputs visualization
            isEnabled: e.isEnabled,
            description: e.description,
          )).toList(),
          keyPlaceholder: "Key",
          valuePlaceholder: "Value (Text)",
          onRowAdded: () => notifier.addFormData(),
          onRowDeleted: (index) => notifier.removeFormData(index),
          onRowUpdated: (index, row) {
            notifier.updateFormData(index, FormDataFieldModel(
              key: row.key,
              value: row.value,
              type: 'text', // TODO: Support file type toggle in UI
              isEnabled: row.isEnabled,
              description: row.description,
            ));
          }, 
        );
        
      case BodyType.xWwwFormUrlEncoded:
        return KeyValueTableWidget(
          rows: request.urlEncodedData.map((e) => KeyValueRow(
            key: e.key,
            value: e.value,
            isEnabled: e.isEnabled,
            description: e.description,
          )).toList(),
          onRowAdded: () => notifier.addUrlEncoded(),
          onRowDeleted: (index) => notifier.removeUrlEncoded(index),
          onRowUpdated: (index, row) {
            notifier.updateUrlEncoded(index, UrlEncodedFieldModel(
              key: row.key,
              value: row.value,
              isEnabled: row.isEnabled,
              description: row.description,
            ));
          },
        );
    }
  }

  String _formatBodyType(BodyType type) {
    switch (type) {
      case BodyType.none: return "None";
      case BodyType.json: return "JSON (application/json)";
      case BodyType.text: return "Text (text/plain)";
      case BodyType.xml: return "XML (application/xml)";
      case BodyType.formData: return "Multipart Form";
      case BodyType.xWwwFormUrlEncoded: return "Form URL Encoded";
    }
  }
}
