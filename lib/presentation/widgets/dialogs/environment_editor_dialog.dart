import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../../application/providers/environment_provider.dart';
import '../../../../application/providers/core_providers.dart';
import '../../../../application/providers/workspace_provider.dart';
import '../../../../domain/models/environment_model.dart';
import '../common/key_value_table_widget.dart';

class EnvironmentEditorDialog extends ConsumerStatefulWidget {
  const EnvironmentEditorDialog({super.key});

  @override
  ConsumerState<EnvironmentEditorDialog> createState() => _EnvironmentEditorDialogState();
}

class _EnvironmentEditorDialogState extends ConsumerState<EnvironmentEditorDialog> {
  String? _selectedId;
  EnvironmentModel? _editingEnv;
  bool _isDirty = false;

  @override
  Widget build(BuildContext context) {
    final environmentsAsync = ref.watch(environmentListProvider);
    final theme = Theme.of(context);

    return Dialog(
      insetPadding: const EdgeInsets.all(40),
      child: Constants.isDesktop ? _buildDesktopLayout(environmentsAsync, theme) : _buildDesktopLayout(environmentsAsync, theme), // TODO: Mobile layout
    );
  }

  Widget _buildDesktopLayout(AsyncValue<List<EnvironmentModel>> environmentsAsync, ThemeData theme) {
    return SizedBox(
      width: 1000,
      height: 700,
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Text("Manage Environments", style: theme.textTheme.titleLarge),
                const Spacer(),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.of(context).pop()),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: Row(
              children: [
                // Sidebar List
                SizedBox(
                  width: 250,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton.icon(
                          onPressed: _createNewEnvironment,
                          icon: const Icon(Icons.add),
                          label: const Text("Add"),
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 40),
                          ),
                        ),
                      ),
                      Expanded(
                        child: environmentsAsync.when(
                          data: (envs) => ListView.builder(
                            itemCount: envs.length,
                            itemBuilder: (context, index) {
                              final env = envs[index];
                              final isSelected = env.id == _selectedId;
                              return ListTile(
                                selected: isSelected,
                                title: Text(env.name),
                                onTap: () => _selectEnvironment(env.id),
                              );
                            },
                          ),
                          loading: () => const Center(child: CircularProgressIndicator()),
                          error: (e, _) => Center(child: Text("Error: $e")),
                        ),
                      ),
                    ],
                  ),
                ),
                const VerticalDivider(width: 1),
                // Main Editor
                Expanded(
                  child: _editingEnv == null
                      ? const Center(child: Text("Select an environment to edit"))
                      : _buildEditor(theme),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditor(ThemeData theme) {
    if (_editingEnv == null) return const SizedBox();

    return Column(
      children: [
        // Name Field
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextFormField(
            initialValue: _editingEnv!.name,
            decoration: const InputDecoration(labelText: "Environment Name", border: OutlineInputBorder()),
            onChanged: (val) {
              setState(() {
                _editingEnv = _editingEnv!.copyWith(name: val);
                _isDirty = true;
              });
            },
          ),
        ),
        // Variables Table
        Expanded(
          child: KeyValueTableWidget(
            keyPlaceholder: "Variable",
            valuePlaceholder: "Initial Value",
            rows: _editingEnv!.variables.map((v) => KeyValueRow(
              key: v.key,
              value: v.value, 
              isEnabled: v.isEnabled,
              description: null, // Model doesn't have description yet?
            )).toList(),
            onRowAdded: () {
              setState(() {
                 final newVars = List<EnvironmentVariableModel>.from(_editingEnv!.variables);
                 newVars.add(EnvironmentVariableModel(id: const Uuid().v4(), key: "", value: "", isEnabled: true));
                 _editingEnv = _editingEnv!.copyWith(variables: newVars);
                 _isDirty = true;
              });
            },
            onRowUpdated: (index, row) {
              setState(() {
                 final newVars = List<EnvironmentVariableModel>.from(_editingEnv!.variables);
                 newVars[index] = newVars[index].copyWith(
                   key: row.key,
                   value: row.value,
                   isEnabled: row.isEnabled,
                 );
                 _editingEnv = _editingEnv!.copyWith(variables: newVars);
                 _isDirty = true;
              });
            },
            onRowDeleted: (index) {
              setState(() {
                 final newVars = List<EnvironmentVariableModel>.from(_editingEnv!.variables);
                 newVars.removeAt(index);
                 _editingEnv = _editingEnv!.copyWith(variables: newVars);
                 _isDirty = true;
              });
            },
          ),
        ),
        // Footer Buttons
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: _deleteCurrentEnvironment,
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                child: const Text("Delete"),
              ),
              const SizedBox(width: 16),
              FilledButton(
                onPressed: _isDirty ? _saveCurrentEnvironment : null,
                child: const Text("Save"),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _createNewEnvironment() async {
    final workspaceId = ref.read(activeWorkspaceIdProvider);
    if (workspaceId == null) return;
    
    // Create in DB
    final repo = ref.read(apiRepositoryProvider);
    await repo.createEnvironment("New Environment", workspaceId);
    
    // Refresh happens via stream automatically. 
    // We might want to auto-select the new one, but stream is async. 
    // For now, user clicks it.
  }

  Future<void> _selectEnvironment(String id) async {
    if (_isDirty) {
       // Warn user? For now just discard or save? keeping it simple: Load new, discard old.
    }
    
    final repo = ref.read(apiRepositoryProvider);
    final env = await repo.getEnvironment(id);
    if (env != null) {
      if (mounted) {
        setState(() {
          _selectedId = id;
          _editingEnv = env;
          _isDirty = false;
        });
      }
    }
  }

  Future<void> _saveCurrentEnvironment() async {
    if (_editingEnv == null) return;
    
    final repo = ref.read(apiRepositoryProvider);
    await repo.updateEnvironment(_editingEnv!);
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Environment Saved")));
      setState(() {
        _isDirty = false;
      });
    }
  }

  Future<void> _deleteCurrentEnvironment() async {
     if (_selectedId == null) return;
     
     final confirm = await showDialog<bool>(
       context: context,
       builder: (c) => AlertDialog(
         title: const Text("Delete Environment?"),
         content: const Text("This action cannot be undone."),
         actions: [
           TextButton(onPressed: () => Navigator.pop(c, false), child: const Text("Cancel")),
           TextButton(onPressed: () => Navigator.pop(c, true), child: const Text("Delete", style: TextStyle(color: Colors.red))),
         ],
       )
     );
     
     if (confirm == true) {
       await ref.read(apiRepositoryProvider).deleteEnvironment(_selectedId!);
       if (mounted) {
         setState(() {
           _selectedId = null;
           _editingEnv = null;
         });
       }
     }
  }
}

class Constants {
  static bool get isDesktop => true; // simplistic
}
