import 'package:flutter/material.dart';
import 'app_state.dart';
import 'dashboard_page.dart';

/// Un solo lugar que lleva a quien ya pagó dentro de la app.
///
/// Before 1.3.1, only the screen where someone tapped Unlock could send them
/// on. If they had left it by the time the store confirmed the payment, the
/// app unlocked silently and the paywall asked them to pay again (this
/// happened to a SafePrep Manager customer on Dec 23, 2026).
class UnlockRouting {
  UnlockRouting._();

  /// Given to MaterialApp in main.dart, so a purchase can navigate no matter
  /// which screen is showing.
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static void openApp() {
    navigatorKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const DashboardPage()),
      (_) => false,
    );
  }

  /// Sends someone who already has access into the app instead of asking them
  /// to pay. Returns true if it did.
  static bool openAppIfPaid() {
    final state = AppState();
    if (!state.hasUnlockedApp || state.isExpired) return false;
    openApp();
    return true;
  }
}
