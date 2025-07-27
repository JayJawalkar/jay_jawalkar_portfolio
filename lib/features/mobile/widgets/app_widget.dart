import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jay_jawalkar/constants/constant_widget.dart';
import 'package:one_clock/one_clock.dart';

class TimeWidget extends StatelessWidget {
  final double frameWidth;

  const TimeWidget({super.key, required this.frameWidth});

  @override
  Widget build(BuildContext context) {
    final double clockSize = frameWidth * 0.28;

    return customContainer(
      vMargin: 5,
      bRadius: frameWidth * 0.06,
      height: clockSize + 34,
      hPadding: frameWidth * 0.05,
      containerColor: Colors.black45,
      child: AnalogClock.dark(
        width: clockSize,
        isLive: true,
        hourHandColor: Colors.black,
        minuteHandColor: Colors.black,
        secondHandColor: Colors.black,
        showSecondHand: true,
        numberColor: Colors.black87,
        showNumbers: true,
        tickColor: Colors.black,
        showAllNumbers: true,
        textScaleFactor: 1.6,
        showTicks: true,
        showDigitalClock: false,
        useMilitaryTime: true,
        datetime: DateTime.now(),
        decoration: BoxDecoration(
          border: Border.all(width: 2.0, color: Colors.black),
          gradient: SweepGradient(
            colors: [
              Colors.green.shade900,
              Colors.green.shade800,
              Colors.green.shade700,
              Colors.green.shade600,
              Colors.green.shade500,
            ],
            stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
            tileMode: TileMode.clamp,
          ),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class DateWidget extends StatelessWidget {
  final double frameWidth;

  const DateWidget({super.key, required this.frameWidth});

  String getTodayDate() => DateFormat('dd').format(DateTime.now());
  String getTodayDayShort() =>
      DateFormat('EEE').format(DateTime.now()).toUpperCase();
  String getTodayMonthShort() =>
      DateFormat('MMM').format(DateTime.now()).toUpperCase();

  @override
  Widget build(BuildContext context) {
    final double fontSizeDay = frameWidth * 0.06;
    final double fontSizeMonth = frameWidth * 0.06;
    final double fontSizeDate = frameWidth * 0.14;

    final String day = getTodayDayShort();
    final String date = getTodayDate();
    final String month = getTodayMonthShort();

    return customContainer(
      vMargin: 5,
      bRadius: frameWidth * 0.06,
      height: frameWidth * 0.37,
      hPadding: frameWidth * 0.06,
      vPadding: frameWidth * 0.03,
      containerColor: Colors.black45,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              Text(
                '$day   ',
                style: TextStyle(fontSize: fontSizeDay, color: Colors.red),
              ),
              Text(
                month,
                style: TextStyle(fontSize: fontSizeMonth, color: Colors.white),
              ),
            ],
          ),
          Text(
            date,
            style: TextStyle(
              fontSize: fontSizeDate,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
