import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class RouteTransitions {
  /// A slide-up fade effect utilizing a playful elastic curve
  static Widget slideUpFade(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return child
        .animate(adapter: ValueAdapter(animation.value))
        .fade(duration: 300.ms)
        .slide(
          begin: const Offset(0, 0.15),
          end: Offset.zero,
          curve: Curves.easeOutCubic,
        );
  }

  /// A modern zoom/scale effect
  static Widget zoomIn(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return child
        .animate(adapter: ValueAdapter(animation.value))
        .fade(duration: 250.ms)
        .scale(
          begin: const Offset(0.92, 0.92),
          end: const Offset(1.0, 1.0),
          curve: Curves.fastOutSlowIn,
        );
  }
}
