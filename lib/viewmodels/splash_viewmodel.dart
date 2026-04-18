import 'package:flutter/foundation.dart';

class SplashViewModel extends ChangeNotifier {
  bool _isAnimationComplete = false;
  bool _isNavigationReady = false;

  bool get isAnimationComplete => _isAnimationComplete;
  bool get isNavigationReady => _isNavigationReady;

  Future<void> initialize() async {
    // Simulate app initialization (fetching remote config, etc.)
    await Future.delayed(const Duration(milliseconds: 500));

    // Wait for animation to complete (done externally in the view)
  }

  void onAnimationComplete() {
    _isAnimationComplete = true;
    _isNavigationReady = true;
    notifyListeners();
  }
}
