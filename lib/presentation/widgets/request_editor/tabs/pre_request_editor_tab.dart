import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../application/providers/request_editor_provider.dart';
import '../../common/script_editor_widget.dart';

class PreRequestEditorTab extends ConsumerWidget {
  const PreRequestEditorTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final script = ref.watch(requestEditorProvider.select((v) => v.preRequestScript)) ?? '';
    
    return ScriptEditorWidget(
      initialCode: script,
      onChanged: (val) {
        ref.read(requestEditorProvider.notifier).updatePreRequestScript(val);
      },
    );
  }
}
