import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jay_jawalkar/constants/base_app.dart';
import 'package:jay_jawalkar/constants/constants.dart';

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
      color: const Color(0xFFF2F2F7), // iOS background color
      child: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeaderSection(),
            const SizedBox(height: 20),
            _buildInfoSection('Personal Information', [
              {'title': 'Name', 'subtitle': 'Jay Jawalkar'},
              {'title': 'Education', 'subtitle': 'Computer Engineering'},
              {'title': 'Experience', 'subtitle': '2+ Years'},
            ]),
            const SizedBox(height: 16),
            _buildInfoSection('Professional', [
              {'title': 'Designation', 'subtitle': 'Flutter Dev'},
              {'title': 'Status', 'subtitle': 'Open to Work'},
              {'title': 'Workplace', 'subtitle': 'Uddhav Innovations'},
              {'title': 'Internship', 'subtitle': 'FTFL Technologies'},
            ]),
            const SizedBox(height: 16),
            _buildInfoSection('App Information', [
              {'title': 'Live Applications', 'subtitle': '2'},
              {'title': 'Version', 'subtitle': '1.0.2'},
            ]),
            const SizedBox(height: 20),
            _buildFooterSection(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      padding: const EdgeInsets.only(top: 20, bottom: 16),
      child: Column(
        children: [
          Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.shade200,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ],
              image: const DecorationImage(
                image: AssetImage(Constants.myPhoto),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Jay Jawalkar',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: CupertinoColors.black,
            ),
          ),
          Text(
            'Flutter Developer',
            style: TextStyle(fontSize: 10, color: CupertinoColors.systemGrey),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(
    String sectionTitle,
    List<Map<String, String>> items,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, right: 8, bottom: 5),
          child: Text(
            sectionTitle.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              color: CupertinoColors.systemGrey,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: CupertinoColors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 5,
                spreadRadius: 0,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            children:
                items.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  return Column(
                    children: [
                      _iosStyleListTile(
                        title: item['title'] ?? '',
                        subtitle: item['subtitle'] ?? '',
                        showDivider: index < items.length - 1,
                      ),
                    ],
                  );
                }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildFooterSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE5F2FF), // Light blue background
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: CupertinoColors.systemBlue.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            CupertinoIcons.info_circle,
            color: CupertinoColors.systemBlue,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Do explore all the applications. Each application showcases different aspects of my skills and experience.',
              style: TextStyle(
                fontSize: 10,
                color: CupertinoColors.systemBlue.withOpacity(0.8),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _iosStyleListTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool showDivider;

  const _iosStyleListTile({
    required this.title,
    required this.subtitle,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border:
            showDivider
                ? Border(
                  bottom: BorderSide(
                    color: CupertinoColors.systemGrey5,
                    width: 0.5,
                  ),
                )
                : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: CupertinoColors.black),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: CupertinoColors.systemGrey,
            ),
          ),
        ],
      ),
    );
  }
}
