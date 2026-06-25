import 'dart:ui';
import 'package:flutter/material.dart';

/// A premium, cyber-themed back button with glassmorphic backdrop filter,
/// neon glow effects, and micro-animations for hover and press states.
class CyberBackButton extends StatefulWidget {
  /// The callback to execute when the button is pressed.
  /// If null, it defaults to [Navigator.pop].
  final VoidCallback? onPressed;

  /// The custom glow color for the neon cyber styling.
  /// Defaults to a bright cyan/neon blue typical of cybersecurity themes.
  final Color glowColor;

  const CyberBackButton({
    super.key,
    this.onPressed,
    this.glowColor = const Color(0xFF00E5FF),
  });

  @override
  State<CyberBackButton> createState() => _CyberBackButtonState();
}

class _CyberBackButtonState extends State<CyberBackButton> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    // Micro-animation configuration values based on user interaction states
    final double scale = _isPressed ? 0.92 : (_isHovered ? 1.06 : 1.0);
    final double glowOpacity = _isPressed ? 0.6 : (_isHovered ? 0.45 : 0.2);
    final double blurRadius = _isPressed ? 14.0 : (_isHovered ? 10.0 : 6.0);
    final Color currentBorderColor = _isHovered 
        ? widget.glowColor 
        : widget.glowColor.withValues(alpha: 0.3);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) {
          setState(() => _isPressed = false);
          if (widget.onPressed != null) {
            widget.onPressed!();
          } else {
            Navigator.of(context).pop();
          }
        },
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedScale(
          scale: scale,
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOutCubic,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: widget.glowColor.withValues(alpha: glowOpacity),
                  blurRadius: blurRadius,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D1527).withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: currentBorderColor,
                      width: 1.5,
                    ),
                  ),
                  child: const SizedBox(
                    width: 24,
                    height: 24,
                    child: Center(
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
