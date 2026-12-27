// Example: credentials come from HITECHCLOUD_RDAP_KEY.
// Run: dart run example/example.dart
import 'package:hitechcloud_rdap/hitechcloud_rdap.dart';

Future<void> main() async {
  final client = Rdap();
  try {
    final result = await client.system.health();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
