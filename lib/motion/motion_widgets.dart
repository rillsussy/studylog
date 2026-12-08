import 'package:flutter/material.dart';

import 'motion_tokens.dart';

/// Umpan balik sentuhan halus (skala 0.97) tanpa mengganggu gesture tap anak.
class PressableScale extends StatefulWidget {
  final Widget child;
  final double scale;

  const PressableScale({
    super.key,
    required this.child,
    this.scale = AppMotion.pressScale,
  });

  @override
  State<PressableScale> createState() => _PressableScaleState();
}

class _PressableScaleState extends State<PressableScale> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _setPressed(true),
      onPointerUp: (_) => _setPressed(false),
      onPointerCancel: (_) => _setPressed(false),
      child: AnimatedScale(
        scale: _pressed ? widget.scale : 1.0,
        duration: AppMotion.duration(context, AppMotion.pressDuration),
        curve: AppMotion.open,
        child: widget.child,
      ),
    );
  }
}

/// Logo resmi StudyLog dengan animasi muncul one-shot yang tenang lalu diam.
class StudyLogLogo extends StatelessWidget {
  final double size;

  const StudyLogLogo({super.key, this.size = 36});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(size * 0.3);

    final badge = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.35)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        'assets/images/studylog_logo.png',
        fit: BoxFit.cover,
        filterQuality: FilterQuality.medium,
      ),
    );

    if (AppMotion.reduceMotion(context)) {
      return badge;
    }

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: 1.0),
      duration: AppMotion.logoRevealDuration,
      curve: AppMotion.open,
      child: badge,
      builder: (context, t, child) {
        final scale = 0.94 + (0.06 * t);
        final angle = -0.05 * (1.0 - t);
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.rotate(
            angle: angle,
            child: Transform.scale(scale: scale, child: child),
          ),
        );
      },
    );
  }
}

/// Teks angka statistik yang berhitung halus ketika nilainya berubah.
class SmoothNumberText extends StatelessWidget {
  final int value;
  final TextStyle? style;

  const SmoothNumberText({super.key, required this.value, this.style});

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.duration(
      context,
      AppMotion.numberCountDuration,
    );

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: value.toDouble()),
      duration: duration,
      curve: AppMotion.open,
      builder: (context, animatedValue, _) {
        return Text(
          '${animatedValue.round()}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: style,
        );
      },
    );
  }
}

/// Transisi ikon halus (skala 0.90 -> 1.0 + fade, tidak pernah dari skala 0).
class SmoothIconSwap extends StatelessWidget {
  final Widget child;

  const SmoothIconSwap({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final inDuration = AppMotion.duration(context, AppMotion.stateDuration);
    final outDuration = AppMotion.duration(context, AppMotion.pressDuration);

    return AnimatedSwitcher(
      duration: inDuration,
      reverseDuration: outDuration,
      switchInCurve: AppMotion.open,
      switchOutCurve: AppMotion.exit,
      transitionBuilder: (widget, animation) {
        final scale = Tween<double>(begin: 0.90, end: 1.0).animate(animation);
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(scale: scale, child: widget),
        );
      },
      child: child,
    );
  }
}
