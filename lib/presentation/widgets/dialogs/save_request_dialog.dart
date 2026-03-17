import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sharp_api_client/application/providers/core_providers.dart';
import 'package:sharp_api_client/application/providers/collection_provider.dart';
import 'package:sharp_api_client/domain/models/request_model.dart';
import 'package:sharp_api_client/infrastructure/database/database.dart'; // For Collection type

class SaveRequestDialog extends ConsumerStatefulWidget {
  final RequestModel currentRequest;

  const SaveRequestDialog({super.key, required this.currentRequest});

  @override
  ConsumerState<SaveRequestDialog> createState() => _SaveRequestDialogState();
}

class _SaveRequestDialogState extends ConsumerState<SaveRequestDialog> {
  final _nameController = TextEditingController();
  String? _selectedCollectionId;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.currentRequest.name;
    _selectedCollectionId = widget.currentRequest.collectionId;
  }

  @override
  Widget build(BuildContext context) {
    final collectionsAsync = ref.watch(collectionStreamProvider);

    return AlertDialog(
      title: const Text("Save Request"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: "Request Name", border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          collectionsAsync.when(
            data: (collections) {
              if (collections.isEmpty) {
                return const Text("No collections found. Create one first.", style: TextStyle(color: Colors.red));
              }
              // Ensure selection is valid
              if (_selectedCollectionId == null || !collections.any((c) => c.id == _selectedCollectionId)) {
                _selectedCollectionId = collections.first.id;
              }
              
              return DropdownButtonFormField<String>(
                value: _selectedCollectionId,
                decoration: const InputDecoration(labelText: "Collection", border: OutlineInputBorder()),
                items: collections.map((c) => DropdownMenuItem(value: c.id, child: Text(c.name))).toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedCollectionId = val;
                  });
                },
              );
            },
            loading: () => const CircularProgressIndicator(),
            error: (e, _) => Text("Error loading collections: $e"),
          )
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
        ElevatedButton(
          onPressed: () async {
            final name = _nameController.text.trim();
            if (name.isEmpty || _selectedCollectionId == null) return;

            final apiRepo = ref.read(apiRepositoryProvider);
            
            // Save request with new name and collection ID
            // We reuse the current ID to overwrite if it's the same request being edited
            // But if it was "New Request" (no ID or temp ID), we might want new ID? 
            // For now, let's assume overwriting the current editor state into DB.
            // If the user wants "Save As", we'd generate a new ID.
            // Here we implement "Save / Overwrite".
            
            final updatedRequest = widget.currentRequest.copyWith(
              name: name,
              collectionId: _selectedCollectionId,
            );
            
            await apiRepo.saveRequest(updatedRequest);
            if (mounted) Navigator.pop(context, updatedRequest);
          },
          child: const Text("Save"),
        ),
      ],
    );
  }
}
