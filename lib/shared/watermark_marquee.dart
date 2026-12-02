import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';

enum MarqueeDirection { left, right }

/// Filigrane ARGUS qui défile à l'infini dans une bande horizontale.
///
/// Le texte est répété tous les [spacing] px pour que la boucle soit
/// invisible. Le défilement est coupé si le système demande de réduire
/// les animations.
class WatermarkMarquee extends StatefulWidget {
  const WatermarkMarquee({
    super.key,
    this.text = 'ARGUS',
    this.direction = MarqueeDirection.left,
    this.speed = 30,
    this.spacing = ArgusSpace.s8,
    this.startOffset = -12,
  });

  final String text;
  final MarqueeDirection direction;

  /// Vitesse en px par seconde.
  final double speed;

  /// Écart entre deux répétitions du texte.
  final double spacing;

  /// Décalage horizontal de départ (position Figma).
  final double startOffset;

  @override
  State<WatermarkMarquee> createState() => _WatermarkMarqueeState();
}

class _WatermarkMarqueeState extends State<WatermarkMarquee>
    with SingleTickerProviderStateMixin {
  /// Horloge commune à tous les filigranes : d'un écran à l'autre, le
  /// défilement reprend exactement où il en était, sans saut.
  static final _clock = Stopwatch()..start();

  /// Le contrôleur ne sert qu'à redessiner à chaque image.
  late final AnimationController _controller = AnimationController(vsync: this);
  double _segment = 0;
  bool _animating = false;

  TextStyle get _style => ArgusText.watermark;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _measure();
  }

  @override
  void didUpdateWidget(WatermarkMarquee oldWidget) {
    super.didUpdateWidget(oldWidget);
    _measure();
  }

  void _measure() {
    final painter = TextPainter(
      text: TextSpan(text: widget.text, style: _style),
      textDirection: TextDirection.ltr,
      textScaler: TextScaler.noScaling,
      maxLines: 1,
    )..layout();
    _segment = painter.width + widget.spacing;
    painter.dispose();

    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    _animating = !reduceMotion && widget.speed > 0;
    if (!_animating) {
      _controller.stop();
      return;
    }
    if (!_controller.isAnimating) {
      _controller.duration = const Duration(seconds: 1);
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lineHeight = _style.fontSize! * _style.height!;

    return ExcludeSemantics(
      child: SizedBox(
        height: lineHeight,
        child: ClipRect(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final copies = (constraints.maxWidth / _segment).ceil() + 2;
              final text = Text(
                widget.text,
                style: _style,
                maxLines: 1,
                softWrap: false,
                textScaler: TextScaler.noScaling,
              );

              return AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  final seconds =
                      _clock.elapsedMicroseconds / Duration.microsecondsPerSecond;
                  final shift = _animating
                      ? (seconds * widget.speed) % _segment
                      : 0.0;
                  final offset = widget.direction == MarqueeDirection.left
                      ? -shift
                      : shift - _segment;

                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      for (var i = 0; i < copies; i++)
                        Positioned(
                          left: widget.startOffset + offset + i * _segment,
                          top: 0,
                          child: text,
                        ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
