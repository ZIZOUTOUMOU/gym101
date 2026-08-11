import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym101/models/user_profile.dart';
import 'package:gym101/services/auth_service.dart';
import 'package:gym101/services/firestore_service.dart';

/// The signed-in user's profile, or null when signed out.
///
/// Every route into the app - email sign-in, registration, Google, anonymous,
/// and relaunching with a saved session - ends with [authStateProvider]
/// emitting a user, so ensuring the document here covers all of them at once
/// rather than needing a call at each call site.
final userProfileProvider = StreamProvider<UserProfile?>((ref) async* {
  final authUser = ref.watch(authStateProvider).valueOrNull;

  // Previously this returned `const Stream.empty()`, which never emits, so
  // anything awaiting the profile stayed in a loading state forever.
  if (authUser == null) {
    yield null;
    return;
  }

  final firestore = ref.read(firestoreServiceProvider);
  await firestore.ensureProfile(authUser);
  yield* firestore.profileStream(authUser.uid);
});
