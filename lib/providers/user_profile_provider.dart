import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym101/models/user_profile.dart';
import 'package:gym101/services/auth_service.dart';
import 'package:gym101/services/firestore_service.dart';

final userProfileProvider = StreamProvider<UserProfile?>((ref) {
  final authUser = ref.watch(authStateProvider).valueOrNull;
  if (authUser == null) return const Stream.empty();
  return ref.read(firestoreServiceProvider).profileStream(authUser.uid);
});
