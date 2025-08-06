import 'package:flutter/material.dart';
import 'package:jay_jawalkar/constants/constants.dart';
import 'package:jay_jawalkar/features/mobile/widgets/app_widget.dart';
import 'package:jay_jawalkar/features/mobile/widgets/applications_image.dart';
import 'package:jay_jawalkar/features/mobile/widgets/bottom_applications.dart';
import 'package:jay_jawalkar/features/mobile/widgets/show_top_data.dart';
import 'package:jay_jawalkar/features/mobile_applications/about/views/about_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/appstore/views/appstore_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/buisness/views/buisness_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/calculator/views/calculator_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/camera/views/camera_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/education/views/education_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/facetime/views/facetime_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/files/views/files_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/github/views/github_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/mail/views/mail_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/message/views/message_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/notes/views/notes_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/phone/views/phone_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/safari/views/safari_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/settings/views/settings_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/wallet/views/wallet_screen.dart';
import 'package:jay_jawalkar/features/mobile_applications/weather/views/weather_screen.dart';

class MobileFrame extends StatefulWidget {
  final bool isUnlocked;

  const MobileFrame({super.key, this.isUnlocked = false, required bool isCompactMode});

  @override
  State<MobileFrame> createState() => _MobileFrameState();
}

class _MobileFrameState extends State<MobileFrame> {
  int selectedIndex = 0;
  late bool _isUnlocked;

  @override
  void initState() {
    super.initState();
    _isUnlocked = widget.isUnlocked;
  }

  @override
  void didUpdateWidget(MobileFrame oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isUnlocked != widget.isUnlocked) {
      setState(() {
        _isUnlocked = widget.isUnlocked;
        if (!_isUnlocked) {
          selectedIndex = 0; // Reset to home screen when locked
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Use fixed dimensions instead of screen-relative
    final double frameHeight = 650; // Fixed height
    final double frameAspectRatio = 9 / 20; // Typical iPhone screen ratio
    final double frameWidth = frameHeight * frameAspectRatio;

    final List<dynamic> screens = [
      {
        'index': 1,
        'widget': AppstoreScreen(
          frameHeight: frameHeight,
          frameAspectRatio: frameAspectRatio,
          frameWidth: frameWidth,
          onBack: () {
            backButton();
          },
        ),
      },
      {
        'index': 2,
        'widget': EducationScreen(
          frameHeight: frameHeight,
          frameAspectRatio: frameAspectRatio,
          frameWidth: frameWidth,
          onBack: () {
            backButton();
          },
        ),
      },
      {
        'index': 3,
        'widget': CalculatorScreen(
          frameHeight: frameHeight,
          frameAspectRatio: frameAspectRatio,
          frameWidth: frameWidth,
          onBack: () {
            backButton();
          },
        ),
      },
      {
        'index': 4,
        'widget': CameraScreen(
          frameHeight: frameHeight,
          frameAspectRatio: frameAspectRatio,
          frameWidth: frameWidth,
          onBack: () {
            backButton();
          },
        ),
      },
      {
        'index': 5,
        'widget': AboutScreen(
          frameHeight: frameHeight,
          frameAspectRatio: frameAspectRatio,
          frameWidth: frameWidth,
          onBack: () {
            backButton();
          },
        ),
      },
      {
        'index': 6,
        'widget': FacetimeScreen(
          frameHeight: frameHeight,
          frameAspectRatio: frameAspectRatio,
          frameWidth: frameWidth,
          onBack: () {
            backButton();
          },
        ),
      },
      {
        'index': 7,
        'widget': FilesScreen(
          frameHeight: frameHeight,
          frameAspectRatio: frameAspectRatio,
          frameWidth: frameWidth,
          onBack: () {
            backButton();
          },
        ),
      },
      {
        'index': 8,
        'widget': GithubScreen(
          frameHeight: frameHeight,
          frameAspectRatio: frameAspectRatio,
          frameWidth: frameWidth,
          onBack: () {
            backButton();
          },
        ),
      },
      {
        'index': 9,
        'widget': NotesScreen(
          frameHeight: frameHeight,
          frameAspectRatio: frameAspectRatio,
          frameWidth: frameWidth,
          onBack: () {
            backButton();
          },
        ),
      },
      {
        'index': 10,
        'widget': SettingsScreen(
          frameHeight: frameHeight,
          frameAspectRatio: frameAspectRatio,
          frameWidth: frameWidth,
          onBack: () {
            backButton();
          },
        ),
      },
      {
        'index': 11,
        'widget': WalletScreen(
          frameHeight: frameHeight,
          frameAspectRatio: frameAspectRatio,
          frameWidth: frameWidth,
          onBack: () {
            backButton();
          },
        ),
      },
      {
        'index': 12,
        'widget': SafariScreen(
          frameHeight: frameHeight,
          frameAspectRatio: frameAspectRatio,
          frameWidth: frameWidth,
          onBack: () {
            backButton();
          },
        ),
      },
      {
        'index': 13,
        'widget': WeatherScreen(
          frameHeight: frameHeight,
          frameAspectRatio: frameAspectRatio,
          frameWidth: frameWidth,
          onBack: () {
            backButton();
          },
        ),
      },
    ];

    return Center(
      child: SizedBox(
        height: frameHeight,
        width: frameWidth,
        child: Stack(
          children: [
            // Background - Lock screen or Home screen
            if (!_isUnlocked)
              // Lock Screen
              _buildLockScreen(frameWidth, frameHeight)
            else if (selectedIndex == 0)
              // Home Screen with wallpaper
              Align(
                alignment: Alignment.center,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(60),
                  child: Image.asset(
                    Constants.iphoneWallpaper1,
                    fit: BoxFit.cover,
                    width: frameWidth - 10,
                    height: frameHeight - 10,
                  ),
                ),
              ),

            // Frame image overlay
            Positioned.fill(
              child: Image.asset(
                Constants.iphoneFrame,
                fit: BoxFit.fill,
                width: frameWidth,
                height: frameHeight,
              ),
            ),

            // Home screen elements (only show when unlocked and on home)
            if (_isUnlocked && selectedIndex == 0) ...[
              // Date and Time widgets
              Container(
                height: frameHeight * 0.32,
                padding: EdgeInsets.only(top: frameHeight * 0.05),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    DateWidget(frameWidth: frameWidth),
                    TimeWidget(frameWidth: frameWidth),
                  ],
                ),
              ),
              // App icons
              ApplicationsImage(
                onAppTap: (int index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                frameWidth: frameWidth,
              ),

              // Bottom dock apps
              Positioned(
                bottom: frameHeight * 0.04,
                left: frameWidth * 0.056,
                right: frameWidth * 0.05,
                child: BottomApplications(
                  frameWidth: frameWidth,
                  onTap1: () {
                    setState(() {
                      selectedIndex = 14;
                    });
                  },
                  onTap2: () {
                    setState(() {
                      selectedIndex = 15;
                    });
                  },
                  onTap3: () {
                    setState(() {
                      selectedIndex = 16;
                    });
                  },
                  onTap4: () {
                    setState(() {
                      selectedIndex = 17;
                    });
                  },
                ),
              ),
            ],

            // App screens (only show when unlocked)
            if (_isUnlocked) ...[
              if (selectedIndex > 0 && selectedIndex <= 13)
                screens.firstWhere(
                  (e) => e['index'] == selectedIndex,
                )['widget'],

              if (selectedIndex == 14)
                PhoneScreen(
                  frameHeight: frameHeight,
                  frameAspectRatio: frameAspectRatio,
                  frameWidth: frameWidth,
                  onBack: backButton,
                ),

              if (selectedIndex == 15)
                MailScreen(
                  frameHeight: frameHeight,
                  frameAspectRatio: frameAspectRatio,
                  frameWidth: frameWidth,
                  onBack: backButton,
                ),

              if (selectedIndex == 16)
                MessageScreen(
                  frameHeight: frameHeight,
                  frameAspectRatio: frameAspectRatio,
                  frameWidth: frameWidth,
                  onBack: backButton,
                ),

              if (selectedIndex == 17)
                BuisnessScreen(
                  frameHeight: frameHeight,
                  frameAspectRatio: frameAspectRatio,
                  frameWidth: frameWidth,
                  onBack: backButton,
                ),
            ],

            // Status bar (always visible when unlocked)
            if (_isUnlocked)
              SizedBox(
                height: 75,
                child: ShowTopData(
                  frameWidth: frameWidth,
                  frameHeight: frameHeight,
                ),
              ),

            if (_isUnlocked && selectedIndex != 0)
              Positioned(
                left: frameWidth * 0.4 - 5,
                top: 10,
                child: Image.asset(
                  Constants.dynamicIsland,
                  height: 50,
                  width: frameWidth * 0.25,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLockScreen(double frameWidth, double frameHeight) {
    return Align(
      alignment: Alignment.center,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(60),
        child: Container(
          width: frameWidth - 10,
          height: frameHeight - 10,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.black, Colors.grey.shade900, Colors.black],
              stops: [0.0, 0.5, 1.0],
            ),
          ),
          child: Stack(
            children: [
              // Lock screen wallpaper (darker version)
              Opacity(
                opacity: 0.3,
                child: Image.asset(
                  Constants.iphoneWallpaper1,
                  fit: BoxFit.cover,
                  width: frameWidth - 10,
                  height: frameHeight - 10,
                ),
              ),

              // Lock screen content
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Current time
                    Text(
                      _getCurrentTime(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: frameWidth * 0.15,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                    SizedBox(height: 8),

                    // Current date
                    Text(
                      _getCurrentDate(),
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: frameWidth * 0.05,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    SizedBox(height: frameHeight * 0.15),

                    // Lock icon
                    Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.lock_outline,
                        color: Colors.white,
                        size: frameWidth * 0.08,
                      ),
                    ),
                    SizedBox(height: 20),

                    // Unlock message
                    Text(
                      "Device Locked",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: frameWidth * 0.04,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Use terminal to unlock",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: frameWidth * 0.03,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),

              // Bottom indicator
              Positioned(
                bottom: 30,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: frameWidth * 0.3,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getCurrentTime() {
    final now = DateTime.now();
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String _getCurrentDate() {
    final now = DateTime.now();
    final weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${weekdays[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}';
  }

  void backButton() {
    return setState(() {
      selectedIndex = 0;
    });
  }
}
