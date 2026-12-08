import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';

/// Effet glitch « terminal » sur n'importe quel widget.
///
/// Au survol (souris) ou à l'appui (tactile), joue de courtes rafales :
/// - séparation des couleurs : deux copies teintées décalées derrière ;
/// - tranches horizontales du widget décalées de quelques pixels ;
/// - léger tremblement de l'ensemble.
///
/// Tant que la souris reste dessus, une nouvelle rafale part à intervalle
/// aléatoire. Avec [idleInterval], des rafales partent aussi d'elles-mêmes,
/// sans interaction. Désactivé si l'appareil demande de réduire les
/// animations.
class Glitch extends StatefulWidget {
  const Glitch({
    super.key,
    required this.child,
    this.enabled = true,
    this.strength = 4,
    this.colors = const (ArgusColors.signal, ArgusColors.glow),
    this.idleInterval,
  });

  final Widget child;
  final bool enabled;

  /// Décalage maximal en pixels.
  final double strength;

  /// Teintes des deux copies décalées (gauche, droite).
  final (Color, Color) colors;

  /// Pause aléatoire (min, max) entre deux rafales spontanées.
  /// `null` : rafales uniquement au survol et à l'appui.
  final (Duration, Duration)? idleInterval;

  @override
  State<Glitch> createState() => _GlitchState();
}

class _GlitchState extends State<Glitch> with SingleTickerProviderStateMixin {
  /// Durée d'une rafale, découpée en [_steps] images figées (effet saccadé).
  static const _burstDuration = Duration(milliseconds: 280);
  static const _steps = 7;
  static const _baseKey = ValueKey('glitch-base');

  late final AnimationController _burst = AnimationController(
    vsync: this,
    duration: _burstDuration,
  );
  final _rng = Random();
  int _seed = 0;
  bool _hovered = false;
  Timer? _next;
  Timer? _idle;

  @override
  void initState() {
    super.initState();
    _scheduleIdle();
  }

  @override
  void didUpdateWidget(Glitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.idleInterval != widget.idleInterval ||
        oldWidget.enabled != widget.enabled) {
      _scheduleIdle();
    }
  }

  @override
  void dispose() {
    _next?.cancel();
    _idle?.cancel();
    _burst.dispose();
    super.dispose();
  }

  /// Programme la prochaine rafale spontanée, à un instant tiré au hasard
  /// dans [Glitch.idleInterval]. Rien n'est redessiné pendant l'attente.
  void _scheduleIdle() {
    _idle?.cancel();
    final interval = widget.idleInterval;
    if (interval == null || !widget.enabled) return;
    final (shortest, longest) = interval;
    final pause = shortest + (longest - shortest) * _rng.nextDouble();
    _idle = Timer(pause, () {
      if (!mounted) return;
      // Au survol, les rafales tournent déjà : on ne s'y superpose pas.
      if (!_hovered && !_burst.isAnimating) _play();
      _scheduleIdle();
    });
  }

  void _play() {
    if (!widget.enabled || MediaQuery.disableAnimationsOf(context)) return;
    _next?.cancel();
    _seed = _rng.nextInt(1 << 30);
    _burst.forward(from: 0).whenCompleteOrCancel(() {
      if (!mounted || !_hovered) return;
      // Rafale suivante entre 0,6 et 1,8 s tant que la souris reste dessus.
      _next = Timer(
        Duration(milliseconds: 600 + _rng.nextInt(1200)),
        _play,
      );
    });
  }

  void _onEnter() {
    _hovered = true;
    _play();
  }

  void _onExit() {
    _hovered = false;
    _next?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _onEnter(),
      onExit: (_) => _onExit(),
      child: Listener(
        onPointerDown: (_) => _play(),
        child: AnimatedBuilder(
          animation: _burst,
          builder: (context, _) => _frame(),
        ),
      ),
    );
  }

  /// Le widget d'origine reste toujours le même enfant clé du [Stack] :
  /// son état (survol, appui, focus) survit aux images de glitch.
  Widget _base(Offset offset) => KeyedSubtree(
    key: _baseKey,
    child: Transform.translate(offset: offset, child: widget.child),
  );

  Widget _frame() {
    final t = _burst.value;
    final calm = Stack(
      fit: StackFit.passthrough,
      children: [_base(Offset.zero)],
    );
    if (!_burst.isAnimating || t <= 0 || t >= 1) return calm;

    // Même image pendant toute une étape : tirages stables par étape.
    final step = (t * _steps).floor();
    final r = Random(_seed * 31 + step);
    // Environ une image sur quatre reste calme pour un rendu irrégulier.
    if (r.nextDouble() < 0.25) return calm;

    final s = widget.strength;
    double jitter(double max) => (r.nextDouble() * 2 - 1) * max;
    final split = s * (0.5 + r.nextDouble() * 0.5);

    Widget copy(Widget child) => IgnorePointer(
      child: ExcludeSemantics(child: ExcludeFocus(child: child)),
    );

    Widget ghost(Color color, double dx) => Positioned.fill(
      child: Transform.translate(
        offset: Offset(dx, jitter(s / 4)),
        child: Opacity(
          opacity: 0.75,
          child: ColorFiltered(
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            child: copy(widget.child),
          ),
        ),
      ),
    );

    final slices = <Widget>[
      for (var i = 0, n = 1 + r.nextInt(3); i < n; i++)
        Positioned.fill(
          child: Transform.translate(
            offset: Offset(jitter(s * 1.5), 0),
            child: ClipRect(
              clipper: _Band(
                top: r.nextDouble() * 0.85,
                height: 0.06 + r.nextDouble() * 0.2,
              ),
              child: copy(widget.child),
            ),
          ),
        ),
    ];

    return Stack(
      fit: StackFit.passthrough,
      clipBehavior: Clip.none,
      children: [
        ghost(widget.colors.$1, -split),
        ghost(widget.colors.$2, split),
        _base(Offset(jitter(s / 3), 0)),
        ...slices,
      ],
    );
  }
}

/// Bande horizontale, en fraction de la hauteur du widget.
class _Band extends CustomClipper<Rect> {
  const _Band({required this.top, required this.height});

  final double top;
  final double height;

  @override
  Rect getClip(Size size) => Rect.fromLTWH(
    0,
    size.height * top,
    size.width,
    size.height * height,
  );

  @override
  bool shouldReclip(_Band oldClipper) =>
      oldClipper.top != top || oldClipper.height != height;
}
