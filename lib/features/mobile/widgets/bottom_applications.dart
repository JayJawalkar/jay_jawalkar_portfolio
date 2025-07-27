import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:jay_jawalkar/constants/constants.dart';

class BottomApplications extends StatelessWidget {
  final VoidCallback onTap1;
  final VoidCallback onTap2;
  final VoidCallback onTap3;
  final VoidCallback onTap4;
  final double frameWidth;

  const BottomApplications({
    super.key,
    required this.onTap1,
    required this.onTap2,
    required this.onTap3,
    required this.onTap4,
    required this.frameWidth,
  });

  @override
  Widget build(BuildContext context) {
    final double iconSize = frameWidth * 0.12; // Responsive icon size

    return Container(
      width: frameWidth * 0.9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white30,
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      margin: EdgeInsets.only(left: frameWidth * 0.00, bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          imgAppBottom(
            appLogo: Constants.call,
            appName: 'Phone',
            onTap: onTap1,
            iconSize: iconSize,
          ),
          imgAppBottom(
            appLogo: Constants.email,
            appName: 'Email',
            onTap: onTap2,
            iconSize: iconSize,
          ),
          imgAppBottom(
            appLogo: Constants.message,
            appName: 'Message',
            onTap: onTap3,
            iconSize: iconSize,
          ),
          imgAppBottom(
            appLogo: Constants.buisness,
            appName: '',
            onTap: onTap4,
            iconSize: iconSize,
          ),
        ],
      ),
    );
  }
}

Widget imgAppBottom({
  required String appLogo,
  required String appName,
  required VoidCallback onTap,
  required double iconSize,
}) {
  return InkWell(
    onTap: onTap,
    child: SvgPicture.asset(
      appLogo,
      width: iconSize * 1.1,
      height: iconSize * 1.1,
      fit: BoxFit.contain,
    ),
  );
}
