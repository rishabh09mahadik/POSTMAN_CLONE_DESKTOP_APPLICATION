import 'package:flutter/material.dart';

class ScriptEditorWidget extends StatefulWidget {
  final String initialCode;
  final ValueChanged<String> onChanged;

  const ScriptEditorWidget({
    super.key,
    required this.initialCode,
    required this.onChanged,
  });

  @override
  State<ScriptEditorWidget> createState() => _ScriptEditorWidgetState();
}

class _ScriptEditorWidgetState extends State<ScriptEditorWidget> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialCode);
  }
  
  @override
  void didUpdateWidget(covariant ScriptEditorWidget oldWidget) {
     super.didUpdateWidget(oldWidget);
     if (oldWidget.initialCode != widget.initialCode) {
       if (_controller.text != widget.initialCode) {
         _controller.text = widget.initialCode;
       }
     }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      color: Colors.black87,
      child: TextField(
        controller: _controller,
        maxLines: null,
        expands: true,
        onChanged: widget.onChanged,
        style: const TextStyle(
          color: Colors.greenAccent,
          fontFamily: 'Consolas', // Or Monospace
          fontSize: 14,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: "// Write your JavaScript code here...",
          hintStyle: TextStyle(color: Colors.white24),
        ),
      ),
    );
  }
}
