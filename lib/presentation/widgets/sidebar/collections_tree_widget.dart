import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../application/providers/collection_provider.dart';
import '../../../application/providers/request_list_provider.dart';
import '../../../application/providers/request_editor_provider.dart';
import '../../../application/providers/workspace_provider.dart';
import '../../../application/providers/import_export_provider.dart';
import '../../../application/providers/core_providers.dart';
import '../../../domain/models/request_model.dart';

import 'package:sharp_api_client/presentation/widgets/dialogs/create_collection_dialog.dart';
import 'package:sharp_api_client/presentation/widgets/dialogs/create_request_dialog.dart';
import 'package:sharp_api_client/presentation/widgets/dialogs/create_folder_dialog.dart';

class CollectionsTreeWidget extends ConsumerWidget {
  const CollectionsTreeWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final collectionsAsync = ref.watch(collectionStreamProvider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Collections", style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.upload_file, size: 20),
                    tooltip: "Import Postman Collection",
                    onPressed: () async {
                      final wsId = ref.read(activeWorkspaceIdProvider);
                      if (wsId == null) {
                         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Select a workspace first")));
                         return;
                      }
                      
                      try {
                        await ref.read(importExportServiceProvider).importPostmanCollection(wsId);
                         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Collection Imported Successfully")));
                      } catch (e) {
                         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Import Failed: $e")));
                      }
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.add, size: 20),
                    tooltip: "New Collection",
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (c) => const CreateCollectionDialog(),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: collectionsAsync.when(
            data: (collections) {
              if (collections.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("No collections yet.", style: TextStyle(color: Colors.grey)),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.add),
                        label: const Text("Create Collection"),
                        onPressed: () {
                          showDialog(context: context, builder: (c) => const CreateCollectionDialog());
                        },
                      ),
                    ],
                  ),
                );
              }
              return ListView.builder(
                itemCount: collections.length,
                itemBuilder: (context, index) {
                  final collection = collections[index];
                  return _CollectionTile(collectionId: collection.id, name: collection.name);
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text("Error: $err")),
          ),
        ),
      ],
    );
  }
}

class _CollectionTile extends ConsumerWidget {
  final String collectionId;
  final String name;

  const _CollectionTile({required this.collectionId, required this.name});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final foldersAsync = ref.watch(foldersInCollectionProvider(collectionId));
    final requestsAsync = ref.watch(requestsInCollectionProvider(collectionId));

    return ExpansionTile(
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
      leading: const Icon(Icons.folder_open),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.add, size: 20),
            tooltip: "Add Request",
            onPressed: () {
              showDialog(
                context: context,
                builder: (c) => CreateRequestDialog(collectionId: collectionId),
              );
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) async {
              if (value == 'delete') {
                 // ... delete confirm ...
                 final confirm = await showDialog<bool>(
                  context: context, 
                  builder: (c) => AlertDialog(
                    title: const Text("Delete Collection?"),
                    content: Text("Are you sure you want to delete '$name'?"),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(c, false), child: const Text("Cancel")),
                      TextButton(onPressed: () => Navigator.pop(c, true), child: const Text("Delete", style: TextStyle(color: Colors.red))),
                    ],
                  )
                );
                if (confirm == true) {
                   await ref.read(apiRepositoryProvider).deleteCollection(collectionId);
                }
              } else if (value == 'export') {
                 try {
                   await ref.read(importExportServiceProvider).exportCollection(collectionId);
                   ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Export Success! Saved to file.")));
                 } catch (e) {
                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Export Failed: $e")));
                 }
              } else if (value == 'new_folder') {
                 showDialog(context: context, builder: (c) => CreateFolderDialog(collectionId: collectionId));
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'new_folder', child: Row(children: [Icon(Icons.create_new_folder, size: 18), SizedBox(width: 8), Text("Add Folder")])),
              const PopupMenuItem(value: 'export', child: Row(children: [Icon(Icons.download, size: 18), SizedBox(width: 8), Text("Export JSON")])),
              const PopupMenuItem(value: 'delete', child: Row(children: [Icon(Icons.delete, size: 18, color: Colors.red), SizedBox(width: 8), Text("Delete", style: TextStyle(color: Colors.red))])),
            ],
          ),
        ],
      ),
      childrenPadding: const EdgeInsets.only(left: 16),
      children: [
        // Load Folders
        foldersAsync.when(
          data: (folders) {
             return Column(
               children: folders.map((f) => _FolderTile(
                 folder: f, 
                 collectionId: collectionId,
               )).toList(),
             );
          },
          loading: () => const SizedBox(),
          error: (e, _) => Text("Error folders: $e"),
        ),
        // Load Root Requests
        requestsAsync.when(
          data: (requests) {
             final rootRequests = requests.where((r) => r.folderId == null).toList();
             if (rootRequests.isEmpty && foldersAsync.valueOrNull?.isEmpty == true) {
               return const ListTile(title: Text("Empty", style: TextStyle(color: Colors.grey, fontSize: 13)));
             }
             return Column(
               children: rootRequests.map((req) => _RequestTile(req: req)).toList(),
             );
          },
          loading: () => const Padding(padding: EdgeInsets.all(8.0), child: CircularProgressIndicator(strokeWidth: 2)),
          error: (e, _) => ListTile(title: Text("Error: $e")),
        )
      ],
    );
  }
}

class _FolderTile extends ConsumerWidget {
  final dynamic folder; // RequestFolder type, but dynamic to avoid strict import if not exported directly
  final String collectionId;

  const _FolderTile({required this.folder, required this.collectionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch ALL requests for simplicity, filter locally
    final allRequestsAsync = ref.watch(requestsInCollectionProvider(collectionId));

    return ExpansionTile(
      title: Text(folder.name, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
      leading: const Icon(Icons.folder, size: 20, color: Colors.amber),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
            IconButton(
            icon: const Icon(Icons.add, size: 18),
            tooltip: "Add Request",
            onPressed: () {
               showDialog(
                context: context,
                builder: (c) => CreateRequestDialog(collectionId: collectionId, folderId: folder.id),
              );
            },
          ),
          PopupMenuButton<String>(
             icon: const Icon(Icons.more_vert, size: 18),
             onSelected: (val) async {
               if (val == 'delete') {
                  await ref.read(apiRepositoryProvider).deleteFolder(folder.id);
               }
             },
             itemBuilder: (c) => [
               const PopupMenuItem(value: 'delete', child: Text("Delete Folder", style: TextStyle(color: Colors.red))),
             ],
          )
        ],
      ),
      childrenPadding: const EdgeInsets.only(left: 12),
      children: [
        allRequestsAsync.when(
          data: (requests) {
             final folderRequests = requests.where((r) => r.folderId == folder.id).toList();
             if (folderRequests.isEmpty) return const SizedBox();
             return Column(children: folderRequests.map((r) => _RequestTile(req: r)).toList());
          },
          loading: () => const SizedBox(),
          error: (_,__) => const SizedBox(),
        )
      ],
    );
  }
}

class _RequestTile extends ConsumerWidget {
  final RequestModel req;
  const _RequestTile({required this.req});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      dense: true,
      title: Row(
        children: [
          Text(
            req.method.name.toUpperCase(),
            style: TextStyle(
              fontSize: 10, 
              fontWeight: FontWeight.bold,
              color: _getMethodColor(req.method),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(req.name.isNotEmpty ? req.name : req.url, overflow: TextOverflow.ellipsis)),
        ],
      ),
      onTap: () {
         ref.read(requestEditorProvider.notifier).loadRequest(req);
      },
      trailing: IconButton(
        icon: const Icon(Icons.close, size: 14),
        onPressed: () {
          // Quick delete or confirm? Quick delete for now or confirm
          showDialog(context: context, builder: (c) => AlertDialog(
            title: const Text("Delete Request?"),
            actions: [
              TextButton(onPressed: () => Navigator.pop(c), child: const Text("Cancel")),
              TextButton(onPressed: () {
                ref.read(apiRepositoryProvider).deleteRequest(req.id);
                Navigator.pop(c);
              }, child: const Text("Delete", style: TextStyle(color: Colors.red))),
            ],
          ));
        },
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
