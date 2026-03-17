import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

LazyDatabase connect() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final appDir = Directory(p.join(dbFolder.path, 'SharpApiClient'));
    if (!await appDir.exists()) {
      await appDir.create(recursive: true);
    }
    final file = File(p.join(appDir.path, 'db.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
