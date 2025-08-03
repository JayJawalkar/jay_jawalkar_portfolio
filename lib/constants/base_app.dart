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
  final Color? titleColor;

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
    this.titleColor,
  });

  @override
  State<BaseAppScreen> createState() => _BaseAppScreenState();
}

class _BaseAppScreenState extends State<BaseAppScreen> {
  @override
  Widget build(BuildContext context) {
    // Detect mobile layout based on screen width
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobileLayout = screenWidth < 600;

    // Calculate responsive dimensions
    double containerWidth;
    double containerHeight;
    double borderRadius;
    EdgeInsets padding;

    if (isMobileLayout) {
      // Mobile layout - larger dimensions for better visibility
      containerWidth = widget.frameWidth - 20; // Reduced margin for more space
      containerHeight =
          widget.frameHeight - 55; // Reduced margin for more height
      borderRadius = widget.frameWidth * 0.15; // Slightly smaller radius
      padding =
          widget.isPadding == true
              ? EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 25,
              ) // Optimized padding
              : EdgeInsets.zero;
    } else {
      // Desktop layout - original dimensions
      containerWidth = widget.frameWidth - 30;
      containerHeight = widget.frameHeight - 29.5;
      borderRadius = widget.frameWidth * 0.14;
      padding =
          widget.isPadding == true
              ? EdgeInsets.symmetric(horizontal: 5, vertical: 30)
              : EdgeInsets.zero;
    }

    return Center(
      child: Container(
        width: containerWidth,
        height: containerHeight,
        padding: padding,
        decoration: BoxDecoration(
          color: widget.color ?? Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Column(
          children: [
            // Header with back button and title
            Container(
              height: isMobileLayout ? 50 : 60, // Responsive header height
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.arrow_back_ios,
                      color: widget.backButtonColor ?? Colors.black,
                      size: isMobileLayout ? 18 : 20, // Responsive icon size
                    ),
                    onPressed: widget.onBack,
                    padding: EdgeInsets.all(isMobileLayout ? 8 : 12),
                  ),
                  SizedBox(width: isMobileLayout ? 4 : 8),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: TextStyle(
                        color: widget.titleColor ?? Colors.black,
                        fontSize:
                            isMobileLayout ? 18 : 16, // Larger font on mobile
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: isMobileLayout ? 8 : 10),

            // Main content area
            Expanded(
              child: Container(width: double.infinity, child: widget.child),
            ),
          ],
        ),
      ),
    );
  }
}
