import 'package:drift/drift.dart';
import 'package:drift/web.dart';

LazyDatabase connect() {
  return LazyDatabase(() async {
    return WebDatabase('sharp_api_client_db', logStatements: true);
  });
}
