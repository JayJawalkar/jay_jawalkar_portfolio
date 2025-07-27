import 'package:flutter/material.dart';
import 'package:jay_jawalkar/constants/base_app.dart';
import 'package:jay_jawalkar/constants/constant_widget.dart';

class AboutScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;
  const AboutScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseAppScreen(
      frameHeight: widget.frameHeight,
      frameWidth: widget.frameWidth,
      frameAspectRatio: widget.frameAspectRatio,
      title: 'About',
      onBack: widget.onBack,
      color: Colors.white.withAlpha(245),
      child: Column(
        children: [
          customContainer(
            bRadius: 10,
            hMargin: 10,
            vPadding: 5,
            hPadding: 5,
            child: Column(
              children: [
                _nameRow(title: 'Name', subtitle: 'Jay Jawalkar'),
                _nameRow(title: 'Experience', subtitle: '2+ Years'),
                _nameRow(title: 'Education', subtitle: 'Computer Engineering'),
                _nameRow(title: 'Live Applications', subtitle: '2'),
                _nameRow(title: 'Version', subtitle: '1.0.2'),

                _nameRow(title: 'Job/Work', subtitle: 'Uddhav Innovations'),
              ],
            ),
          ),
          SizedBox(height: 20),
          customContainer(
            bRadius: 10,
            hMargin: 10,
            vPadding: 5,
            hPadding: 5,
            child: Column(
              children: [
                _nameRow(title: 'Designation', subtitle: 'Flutter Dev'),
                _nameRow(title: 'Status', subtitle: 'Open to Work'),
                _nameRow(title: 'Internship', subtitle: 'FTFL Technologies'),
              ],
            ),
          ),
          SizedBox(height: 20),
          Center(
            child: Text(
              'Do explore all the applications each and every application tells something about me and my skills',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

Widget _nameRow({required String title, required String subtitle}) {
  return customContainer(
    bRadius: 0,
    hPadding: 2,
    vPadding: 8,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            color: Colors.black,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          subtitle,
          style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
        ),
      ],
    ),
  );
}
