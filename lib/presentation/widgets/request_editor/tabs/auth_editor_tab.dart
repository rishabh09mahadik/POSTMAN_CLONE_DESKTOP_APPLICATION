import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sharp_api_client/application/providers/request_editor_provider.dart';
import 'package:sharp_api_client/domain/models/request_model.dart';
import 'package:sharp_api_client/presentation/widgets/common/key_value_table_widget.dart';

class AuthEditorTab extends ConsumerWidget {
  const AuthEditorTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final request = ref.watch(requestEditorProvider);
    final notifier = ref.read(requestEditorProvider.notifier);
    final auth = request.auth ?? const AuthModel.none();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text("Type: ", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              DropdownButton<String>(
                value: _getAuthType(auth),
                items: ["No Auth", "Bearer Token", "Basic Auth", "API Key"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) {
                  if (val == "No Auth") notifier.updateAuth(const AuthModel.none());
                  if (val == "Bearer Token") notifier.updateAuth(const AuthModel.bearer(token: ''));
                  if (val == "Basic Auth") notifier.updateAuth(const AuthModel.basic(username: '', password: ''));
                  if (val == "API Key") notifier.updateAuth(const AuthModel.apiKey(key: '', value: '', location: 'Header'));
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildAuthForm(auth, notifier),
        ],
      ),
    );
  }

  String _getAuthType(AuthModel auth) {
    return auth.map(
      none: (_) => "No Auth",
      bearer: (_) => "Bearer Token",
      basic: (_) => "Basic Auth",
      apiKey: (_) => "API Key",
    );
  }

  Widget _buildAuthForm(AuthModel auth, RequestEditor notifier) {
    return auth.map(
      none: (_) => const Text("This request does not use any authorization.", style: TextStyle(color: Colors.grey)),
      bearer: (a) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           TextField(
            controller: TextEditingController(text: a.token)
              ..selection = TextSelection.fromPosition(TextPosition(offset: (a.token.length))),
            decoration: const InputDecoration(labelText: "Token", border: OutlineInputBorder()),
            onChanged: (val) => notifier.updateAuth(a.copyWith(token: val)),
          ),
        ],
      ),
      basic: (a) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: TextEditingController(text: a.username)
               ..selection = TextSelection.fromPosition(TextPosition(offset: (a.username.length))),
            decoration: const InputDecoration(labelText: "Username", border: OutlineInputBorder()),
            onChanged: (val) => notifier.updateAuth(a.copyWith(username: val)),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: TextEditingController(text: a.password)
               ..selection = TextSelection.fromPosition(TextPosition(offset: (a.password.length))),
            decoration: const InputDecoration(labelText: "Password", border: OutlineInputBorder()),
            obscureText: true,
            onChanged: (val) => notifier.updateAuth(a.copyWith(password: val)),
          ),
        ],
      ),
      apiKey: (a) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: TextEditingController(text: a.key)
               ..selection = TextSelection.fromPosition(TextPosition(offset: (a.key.length))),
            decoration: const InputDecoration(labelText: "Key", border: OutlineInputBorder()),
            onChanged: (val) => notifier.updateAuth(a.copyWith(key: val)),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: TextEditingController(text: a.value)
               ..selection = TextSelection.fromPosition(TextPosition(offset: (a.value.length))),
            decoration: const InputDecoration(labelText: "Value", border: OutlineInputBorder()),
            onChanged: (val) => notifier.updateAuth(a.copyWith(value: val)),
          ),
          const SizedBox(height: 16),
          const Text("Add to"),
          DropdownButton<String>(
            value: a.location,
            items: ["Header", "Query Params"]
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (val) {
              if (val != null) notifier.updateAuth(a.copyWith(location: val));
            },
          ),
        ],
      ),
    );
  }
}
