import 'package:flutter/material.dart';

class ContentEntranceTransition extends StatelessWidget {
  final Animation<double> animation;
  final double delayStart;
  final double delayEnd;
  final Widget child;

  const ContentEntranceTransition({
    super.key,
    required this.animation,
    required this.delayStart,
    required this.delayEnd,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final Animation<double> opacity = Tween<double>(begin: 0.0, end: 1.0)
        .animate(
          CurvedAnimation(
            parent: animation,
            curve: Interval(delayStart, delayEnd, curve: Curves.easeOut),
          ),
        );

    final Animation<Offset> slide =
        Tween<Offset>(begin: const Offset(0.0, 0.18), end: Offset.zero).animate(
          CurvedAnimation(
            parent: animation,
            curve: Interval(delayStart, delayEnd, curve: Curves.easeOutCubic),
          ),
        );

    return FadeTransition(
      opacity: opacity,
      child: SlideTransition(position: slide, child: child),
    );
  }
}
