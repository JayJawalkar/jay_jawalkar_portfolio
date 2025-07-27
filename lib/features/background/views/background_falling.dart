import 'dart:ui';
import 'dart:math';
import 'package:flutter/material.dart';

class BackgroundFalling extends StatefulWidget {
  const BackgroundFalling({super.key});

  @override
  State<BackgroundFalling> createState() => _BackgroundFallingState();
}

class _BackgroundFallingState extends State<BackgroundFalling> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Semi-transparent gradient overlay
        Container(decoration: const BoxDecoration(color: Colors.black)),
        const MouseFollowEffect(),
      ],
    );
  }
}

class MouseFollowEffect extends StatefulWidget {
  const MouseFollowEffect({super.key});

  @override
  State<MouseFollowEffect> createState() => _MouseFollowEffectState();
}

class _MouseFollowEffectState extends State<MouseFollowEffect>
    with SingleTickerProviderStateMixin {
  Offset _targetPosition = Offset.zero;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) {
        setState(() {
          _targetPosition = details.localPosition;
        });
      },
      child: MouseRegion(
        onHover: (event) {
          setState(() {
            _targetPosition = event.position;
          });
        },
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                double scale = 1.0 + 0.1 * sin(_pulseController.value * 2 * pi);
                return Positioned(
                  left: _targetPosition.dx - 150,
                  top: _targetPosition.dy - 150,
                  child: Transform.scale(
                    scale: scale,
                    child: Container(
                      width: 250,
                      height: 250,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.red.withAlpha(70),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.withAlpha(125),
                            blurRadius: 100,
                            spreadRadius: 70,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
                          child: Container(color: Colors.transparent),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
