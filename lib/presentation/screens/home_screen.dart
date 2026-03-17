import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:multi_split_view/multi_split_view.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/sidebar/sidebar_widget.dart';
import '../widgets/request_editor/request_editor_widget.dart';
import '../widgets/response_viewer/response_viewer_widget.dart';

import '../../application/providers/workspace_provider.dart';
import '../../application/providers/core_providers.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bootstrap();
    });
  }

  Future<void> _bootstrap() async {
    // Wait for the stream to emit at least once if needed, or just read standard
    // Actually stream provider might not have data yet.
    // Let's watch the stream in build and react, but strictly.
  }

  @override
  Widget build(BuildContext context) {
    // Auto-select workspace logic
    // We use listen to react to stream changes
    ref.listen(workspaceListProvider, (previous, next) {
      next.whenData((workspaces) async {
        final activeId = ref.read(activeWorkspaceIdProvider);
        if (workspaces.isEmpty) {
           print("Bootstrap: No workspaces found. Creating default...");
           await ref.read(apiRepositoryProvider).createWorkspace("My Workspace");
        } else if (activeId == null) {
           // Auto select first
           print("Bootstrap: Auto-selecting workspace: ${workspaces.first.id}");
           // Use Future.microtask to avoid build collisions if strictly needed, 
           // though Riverpod set state usually handles it.
           Future.microtask(() {
             if (mounted) {
                ref.read(activeWorkspaceIdProvider.notifier).set(workspaces.first.id);
             }
           });
        }
      });
    });

    final theme = Theme.of(context);

    final mainContent = MultiSplitView(
      axis: Axis.vertical,
      initialAreas: [Area(weight: 0.5), Area(weight: 0.5)],
      children: const [
        RequestEditorWidget(),
        ResponseViewerWidget(), 
      ],
    );

    final horizontalSplit = MultiSplitView(
      axis: Axis.horizontal,
      initialAreas: [Area(weight: 0.2, minimalSize: 200), Area(weight: 0.8)],
      children: [
        const SidebarWidget(), 
        MultiSplitViewTheme(
           data: MultiSplitViewThemeData(
             dividerThickness: 4,
             dividerPainter: DividerPainters.grooved2(
               color: theme.dividerColor,
               highlightedColor: theme.colorScheme.primary,
             ),
           ),
           child: mainContent,
        ),
      ],
    );

    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: AppBarWidget(),
      ),
      body: MultiSplitViewTheme(
        data: MultiSplitViewThemeData(
          dividerThickness: 4,
          dividerPainter: DividerPainters.grooved2(
            color: theme.dividerColor,
             highlightedColor: theme.colorScheme.primary,
          ),
        ),
        child: horizontalSplit,
      ),
    );
  }
}
