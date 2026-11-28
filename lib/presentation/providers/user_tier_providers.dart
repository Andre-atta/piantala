import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:piantala/domain/entities/user_entity.dart';
import 'package:piantala/presentation/providers/auth_providers.dart';

/// Livello dell'utente (`free`/`pro`), letto da `users/{uid}.tier`.
/// Scritto solo dal server; se il campo manca o la lettura fallisce = free.
final userTierProvider = StreamProvider<UserTier>((ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return Stream.value(UserTier.free);

  return FirebaseFirestore.instance
      .collection('users')
      .doc(user.uid)
      .snapshots()
      .map(
        (doc) => doc.data()?['tier'] == 'pro' ? UserTier.pro : UserTier.free,
  )
      .transform(
    StreamTransformer<UserTier, UserTier>.fromHandlers(
      handleError: (error, stackTrace, sink) {
        debugPrint('userTierProvider: lettura fallita ($error)');
        sink.add(UserTier.free);
      },
    ),
  )
      .distinct();
});
