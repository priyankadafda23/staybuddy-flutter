import 'package:flutter/foundation.dart';
import 'user_model.dart';

/// Holds the currently authenticated user for the active session.
class UserSession {
  UserSession._();

  static final UserSession instance = UserSession._();

  final ValueNotifier<AppUser?> currentUser = ValueNotifier<AppUser?>(null);

  void setUser(AppUser user) {
    currentUser.value = user;
  }

  void clear() {
    currentUser.value = null;
  }
}
