import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:jay_jawalkar/constants/constants.dart';

class ShowTopData extends StatefulWidget {
  final double frameWidth;
  final double frameHeight;

  const ShowTopData({
    super.key,
    required this.frameWidth,
    required this.frameHeight,
  });

  @override
  State<ShowTopData> createState() => _ShowTopDataState();
}

class _ShowTopDataState extends State<ShowTopData> {
  late Timer timer;
  late String currentTime;

  @override
  void initState() {
    super.initState();
    currentTime = getFormattedTime();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        currentTime = getFormattedTime();
      });
    });
  }

  String getFormattedTime() {
    return DateFormat('HH:mm').format(DateTime.now());
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double iconSize = widget.frameWidth * 0.06;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: widget.frameWidth * 0.07),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              currentTime,
              style: TextStyle(
                fontSize: widget.frameWidth * 0.045,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Row(
            children: [
              _iconsDisplay(asset: Constants.network, iconSize: iconSize * 1.1),
              _iconsDisplay(asset: Constants.wifi, iconSize: iconSize * 1.1),
              _iconsDisplay(asset: Constants.battery, iconSize: iconSize * 1.1),
            ],
          ),
        ],
      ),
    );
  }
}

Widget _iconsDisplay({required String asset, required double iconSize}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 2),
    child: SvgPicture.asset(
      asset,
      height: iconSize,
      width: iconSize,
      fit: BoxFit.contain,
    ),
  );
}
