import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/providers/workspace_provider.dart';
import '../../application/providers/environment_provider.dart';
import 'dialogs/environment_editor_dialog.dart';
import 'dialogs/create_workspace_dialog.dart';
import '../../application/providers/theme_provider.dart';

class AppBarWidget extends ConsumerWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspacesAsync = ref.watch(workspaceListProvider);
    final activeId = ref.watch(activeWorkspaceIdProvider);
    
    final envsAsync = ref.watch(environmentListProvider);
    final activeEnvId = ref.watch(activeEnvironmentIdProvider);

    return AppBar(
      title: Row(
        children: [
          const Text("SharpAPI Client"),
          const SizedBox(width: 20),
          workspacesAsync.when(
            data: (workspaces) {
              return DropdownButton<String>(
                value: activeId, // Can be null
                hint: const Text("Select Workspace", style: TextStyle(color: Colors.white70)),
                dropdownColor: Theme.of(context).primaryColor,
                style: const TextStyle(color: Colors.white),
                underline: Container(height: 1, color: Colors.white54),
                iconEnabledColor: Colors.white,
                items: workspaces.map((w) => DropdownMenuItem(
                  value: w.id,
                  child: Text(w.name),
                )).toList(), 
                onChanged: (id) {
                  if (id != null) {
                    ref.read(activeWorkspaceIdProvider.notifier).set(id);
                  }
                },
              );
            },
            loading: () => const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)),
            error: (e, st) {
              print("AppBar Error: $e");
              return Tooltip(message: "$e", child: const Icon(Icons.error_outline, color: Colors.red));
            },
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white70),
            tooltip: "Create New Workspace",
            onPressed: () {
              showDialog(context: context, builder: (c) => const CreateWorkspaceDialog());
            },
          ),
          const SizedBox(width: 20),
          // Environment Selector
          envsAsync.when(
            data: (envs) {
               return DropdownButton<String?>(
                 value: activeEnvId,
                 hint: const Text("No Environment", style: TextStyle(color: Colors.white70)),
                 dropdownColor: Theme.of(context).primaryColor,
                 style: const TextStyle(color: Colors.white),
                 underline: Container(height: 1, color: Colors.white54),
                 iconEnabledColor: Colors.white,
                 items: [
                   const DropdownMenuItem<String?>(
                     value: null,
                     child: Text("No Environment"),
                   ),
                   ...envs.map((e) => DropdownMenuItem<String?>(
                     value: e.id,
                     child: Text(e.name),
                   )),
                 ],
                 onChanged: (val) {
                    ref.read(activeEnvironmentIdProvider.notifier).set(val);
                 },
               );
            },
            loading: () => const SizedBox(width: 20),
            error: (_, __) => const Icon(Icons.error, color: Colors.red),
          ),
          const SizedBox(width: 10),
          IconButton(
            icon: const Icon(Icons.remove_red_eye_outlined), // Quick view
            tooltip: "Environment Quick View", 
            onPressed: () {
               showDialog(context: context, builder: (c) => const EnvironmentEditorDialog());
            },
          ),
        ],
      ),
      actions: [
        Consumer(
          builder: (context, ref, _) {
            final themeMode = ref.watch(themeNotifierProvider).value ?? ThemeMode.dark;
            final isDark = themeMode == ThemeMode.dark;
            return IconButton(
              icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
              tooltip: isDark ? "Switch to Light Mode" : "Switch to Dark Mode",
              onPressed: () {
                ref.read(themeNotifierProvider.notifier).toggle();
              },
            );
          },
        ),
        IconButton(
             icon: const Icon(Icons.settings),
             tooltip: "Manage Environments",
             onPressed: () {
               showDialog(context: context, builder: (c) => const EnvironmentEditorDialog());
             },
          ),
      ],
    );
  }
}
