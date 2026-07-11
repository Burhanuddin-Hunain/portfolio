import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CustomCursor extends StatefulWidget {
  final Widget child;
  const CustomCursor({super.key, required this.child});

  @override
  State<CustomCursor> createState() => _CustomCursorState();
}

class _CustomCursorState extends State<CustomCursor> {
  Offset _pointerPos = Offset.zero;
  bool _isVisible = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: (event) {
        setState(() {
          _pointerPos = event.position;
          _isVisible = true;
        });
      },
      onExit: (_) {
        setState(() => _isVisible = false);
      },
      opaque: false,
      child: Stack(
        children: [
          widget.child,
          if (_isVisible)
            Positioned(
              left: _pointerPos.dx - 10,
              top: _pointerPos.dy - 10,
              child: IgnorePointer(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 100),
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.3),
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.primaryColor, width: 1),
                  ),
                ),
              ),
            ),
          if (_isVisible)
            Positioned(
              left: _pointerPos.dx - 2,
              top: _pointerPos.dy - 2,
              child: IgnorePointer(
                child: Container(
                  width: 4,
                  height: 4,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
