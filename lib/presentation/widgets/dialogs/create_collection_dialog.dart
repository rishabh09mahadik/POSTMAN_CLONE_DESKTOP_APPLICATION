import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sharp_api_client/application/providers/core_providers.dart';
import 'package:sharp_api_client/application/providers/workspace_provider.dart';

class CreateCollectionDialog extends ConsumerStatefulWidget {
  const CreateCollectionDialog({super.key});

  @override
  ConsumerState<CreateCollectionDialog> createState() => _CreateCollectionDialogState();
}

class _CreateCollectionDialogState extends ConsumerState<CreateCollectionDialog> {
  final _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Create New Collection"),
      content: TextField(
        controller: _nameController,
        decoration: const InputDecoration(labelText: "Collection Name", border: OutlineInputBorder()),
        autofocus: true,
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
        ElevatedButton(
          onPressed: () async {
            final name = _nameController.text.trim();
            if (name.isEmpty) return;

            final workspaceId = ref.read(activeWorkspaceIdProvider);
            print("DEBUG: Creating Collection '$name' in Workspace: $workspaceId");
            
            if (workspaceId != null) {
              await ref.read(apiRepositoryProvider).createCollection(name, workspaceId);
              if (mounted) Navigator.pop(context);
            } else {
              if (mounted) {
                 ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Error: No Active Workspace selected!")));
              }
            }
          },
          child: const Text("Create"),
        ),
      ],
    );
  }
}
