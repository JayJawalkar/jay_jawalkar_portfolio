// base_app_screen.dart
import 'package:flutter/material.dart';

class BaseAppScreen extends StatefulWidget {
  final double frameHeight;
  final double frameWidth;
  final double frameAspectRatio;
  final String title;
  final Widget child;
  final VoidCallback onBack;
  final Color? color;
  final bool? isPadding;
  final Color? backButtonColor;
  const BaseAppScreen({
    super.key,
    required this.frameHeight,
    required this.frameWidth,
    required this.frameAspectRatio,
    required this.title,
    required this.child,
    required this.onBack,
    this.color,
    this.isPadding = true,
    this.backButtonColor,
  });

  @override
  State<BaseAppScreen> createState() => _BaseAppScreenState();
}

class _BaseAppScreenState extends State<BaseAppScreen> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: widget.frameWidth - 30,
        height: widget.frameHeight - 29.5,
        padding:
            widget.isPadding == true
                ? EdgeInsets.symmetric(horizontal: 5, vertical: 30)
                : EdgeInsets.zero,
        decoration: BoxDecoration(
          color: widget.color ?? Colors.white,
          borderRadius: BorderRadius.circular(widget.frameWidth * 0.14),
        ),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.arrow_back_ios,
                    color: widget.backButtonColor ?? Colors.black,
                    size: 20,
                  ),
                  onPressed: widget.onBack,
                ),
                const SizedBox(width: 8),
                Text(
                  widget.title,
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(child: widget.child),
          ],
        ),
      ),
    );
  }
}
