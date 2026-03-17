import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../application/providers/request_editor_provider.dart';
import '../../common/script_editor_widget.dart';

class TestsEditorTab extends ConsumerWidget {
  const TestsEditorTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final script = ref.watch(requestEditorProvider.select((v) => v.testScript)) ?? '';
    
    return ScriptEditorWidget(
      initialCode: script,
      onChanged: (val) {
        ref.read(requestEditorProvider.notifier).updateTestScript(val);
      },
    );
  }
}
