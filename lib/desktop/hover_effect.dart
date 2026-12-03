import "package:flutter/material.dart";

class DesktopHoverEffect extends StatefulWidget {
  const DesktopHoverEffect({super.key, required this.child});

  final Widget child;

  @override
  State<DesktopHoverEffect> createState() => _DesktopHoverEffectState();
}

class _DesktopHoverEffectState extends State<DesktopHoverEffect> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.02 : 1,
        duration: const Duration(milliseconds: 160),
        child: widget.child,
      ),
    );
  }
}
