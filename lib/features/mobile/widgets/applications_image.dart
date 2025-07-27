import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:jay_jawalkar/constants/constants.dart';

class ApplicationsImage extends StatefulWidget {
  final Function(int) onAppTap;
  final double frameWidth;
  const ApplicationsImage({
    super.key,
    required this.onAppTap,
    required this.frameWidth,
  });

  @override
  State<ApplicationsImage> createState() => _ApplicationsImageState();
}

class _ApplicationsImageState extends State<ApplicationsImage> {
  int selectedIndex = 0;
  final List<dynamic> apps = [
    {'logo': Constants.appStore, 'name': 'Appstore', 'index': 1},
    {'logo': Constants.books, 'name': 'Books', 'index': 2},
    {'logo': Constants.calculator, 'name': 'Calculator', 'index': 3},
    {'logo': Constants.camera, 'name': 'Camera', 'index': 4},
    {'logo': Constants.reminders, 'name': 'About', 'index': 5},
    {'logo': Constants.facetime, 'name': 'FaceTime', 'index': 6},
    {'logo': Constants.files, 'name': 'Files', 'index': 7},
    {'logo': Constants.github, 'name': 'Github', 'index': 8},
    {'logo': Constants.notes, 'name': 'Notes', 'index': 9},
    {'logo': Constants.settings, 'name': 'Settings', 'index': 10},
    {'logo': Constants.wallet, 'name': 'Wallet', 'index': 11},
    {'logo': Constants.safari, 'name': 'Safari', 'index': 12},
    {'logo': Constants.weather, 'name': 'Weather', 'index': 13},
  ];
  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;

    final double iconSize = widget.frameWidth * 0.15; // ~15% of frame width
    final double fontSize = widget.frameWidth * 0.035; // ~3.5% for small text

    return Column(
      children: [
        SizedBox(height: height * 0.28),
        GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          itemCount: apps.length,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            return imgApp(
              appLogo: apps[index]['logo'],
              appName: apps[index]['name'],
              onTap: () {
                setState(() {
                  widget.onAppTap(apps[index]['index']);
                });
              },
              iconSize: iconSize,
              fontSize: fontSize,
            );
          },
        ),
      ],
    );
  }
}

Widget imgApp({
  required String appLogo,
  required String appName,
  required VoidCallback onTap,
  required double iconSize,
  required double fontSize,
}) {
  return InkWell(
    onTap: onTap,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          appLogo,
          height: iconSize,
          width: iconSize,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 4),
        Text(
          appName,
          style: TextStyle(
            fontSize: fontSize,
            color: Colors.white,
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );
}
