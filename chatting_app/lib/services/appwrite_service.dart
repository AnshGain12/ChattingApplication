import 'package:appwrite/appwrite.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/appwrite_constants.dart';

final appwriteClientProvider = Provider<Client>((ref) {
  final client = Client()
    ..setEndpoint(AppwriteConstants.endpoint)
    ..setProject(AppwriteConstants.projectId);
  return client;
});

final appwriteAccountProvider = Provider<Account>((ref) {
  return Account(ref.read(appwriteClientProvider));
});

final appwriteDatabasesProvider = Provider<Databases>((ref) {
  return Databases(ref.read(appwriteClientProvider));
});

final appwriteRealtimeProvider = Provider<Realtime>((ref) {
  return Realtime(ref.read(appwriteClientProvider));
});
