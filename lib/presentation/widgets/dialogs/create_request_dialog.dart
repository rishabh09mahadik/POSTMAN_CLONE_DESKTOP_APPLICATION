import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../application/providers/core_providers.dart';
import '../../../domain/models/request_model.dart';
import '../../../application/providers/request_editor_provider.dart';

class CreateRequestDialog extends ConsumerStatefulWidget {
  final String collectionId;
  final String? folderId;
  const CreateRequestDialog({super.key, required this.collectionId, this.folderId});

  @override
  ConsumerState<CreateRequestDialog> createState() => _CreateRequestDialogState();
}

class _CreateRequestDialogState extends ConsumerState<CreateRequestDialog> {
  final _nameController = TextEditingController();
  HttpMethod _method = HttpMethod.get;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("New Request"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameController,
            autofocus: true,
            decoration: const InputDecoration(labelText: "Request Name", hintText: "e.g. Get Users"),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<HttpMethod>(
            value: _method,
            decoration: const InputDecoration(labelText: "Method"),
            items: HttpMethod.values.map((m) => DropdownMenuItem(
              value: m,
              child: Text(m.name.toUpperCase()),
            )).toList(),
            onChanged: (val) {
              if (val != null) setState(() => _method = val);
            },
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
        ElevatedButton(
          onPressed: () async {
            final name = _nameController.text.trim();
            if (name.isEmpty) return;

            final newRequest = RequestModel(
              id: const Uuid().v4(),
              collectionId: widget.collectionId,
              folderId: widget.folderId,
              name: name,
              method: _method,
              url: '',
              headers: [],
              params: [],
            );

            try {
              await ref.read(apiRepositoryProvider).saveRequest(newRequest);
              if (mounted) {
                 Navigator.pop(context);
                 // Optionally load it
                 ref.read(requestEditorProvider.notifier).loadRequest(newRequest);
              }
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
            }
          },
          child: const Text("Create"),
        ),
      ],
    );
  }
}
