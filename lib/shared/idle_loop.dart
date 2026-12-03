import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

/// Rejoue [controller] de 0 à 1, puis attend une pause aléatoire entre
/// [minPause] et [maxPause], et recommence. Pratique pour des animations
/// d'ambiance espacées : rien n'est redessiné pendant les pauses.
///
/// À la fin de chaque passage, le contrôleur revient à 0 : l'animation doit
/// donc avoir le même rendu à 0 et à 1.
class IdleLoop {
  IdleLoop({
    required this.controller,
    required this.minPause,
    required this.maxPause,
    required this.canPlay,
    this.onPlay,
  });

  final AnimationController controller;
  final Duration minPause;
  final Duration maxPause;

  /// Appelé avant chaque passage (ex. : animations réduites, widget démonté).
  final bool Function() canPlay;

  /// Appelé juste avant chaque passage (ex. : tirer une variante au hasard,
  /// changer la durée du contrôleur).
  final VoidCallback? onPlay;

  final _rng = Random();
  Timer? _timer;
  bool _disposed = false;

  /// Lance la boucle, en commençant par une pause.
  void start() => _wait();

  void _wait() {
    final pause = minPause + (maxPause - minPause) * _rng.nextDouble();
    _timer = Timer(pause, _play);
  }

  void _play() {
    if (_disposed) return;
    if (!canPlay()) return _wait();
    onPlay?.call();
    controller.forward(from: 0).whenCompleteOrCancel(() {
      if (_disposed) return;
      controller.value = 0;
      _wait();
    });
  }

  /// À appeler avant `controller.dispose()`.
  void dispose() {
    _disposed = true;
    _timer?.cancel();
  }
}
