import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

class RevealOnVisible extends StatefulWidget {
  const RevealOnVisible({
    required this.id,
    required this.child,
    this.delay = Duration.zero,
    super.key,
  });

  final String id;
  final Widget child;
  final Duration delay;

  @override
  State<RevealOnVisible> createState() => _RevealOnVisibleState();
}

class _RevealOnVisibleState extends State<RevealOnVisible> {
  bool _visible = false;

  @override
  Widget build(BuildContext context) => VisibilityDetector(
        key: Key('reveal-${widget.id}'),
        onVisibilityChanged: (info) {
          if (info.visibleFraction > .08 && !_visible) {
            Future<void>.delayed(widget.delay, () {
              if (mounted) setState(() => _visible = true);
            });
          }
        },
        child: AnimatedOpacity(
          opacity: _visible ? 1 : 0,
          duration: const Duration(milliseconds: 650),
          curve: Curves.easeOutCubic,
          child: AnimatedSlide(
            offset: _visible ? Offset.zero : const Offset(0, .08),
            duration: const Duration(milliseconds: 650),
            curve: Curves.easeOutCubic,
            child: widget.child,
          ),
        ),
      );
}
