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
  const MobileFrame({super.key});

  @override
  State<MobileFrame> createState() => _MobileFrameState();
}

class _MobileFrameState extends State<MobileFrame> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;

    // Define consistent frame size
    final double frameHeight = height * 0.88;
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
            if (selectedIndex == 0)
              ClipRRect(
                borderRadius: BorderRadius.circular(60),
                child: Image.asset(
                  Constants.iphoneWallpaper1,
                  fit: BoxFit.cover,
                  width: frameWidth,
                  height: frameHeight,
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

            if (selectedIndex == 0)
              SizedBox(
                height: height * 0.32,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    DateWidget(frameWidth: frameWidth),
                    TimeWidget(frameWidth: frameWidth),
                  ],
                ),
              ),

            if (selectedIndex == 0)
              ApplicationsImage(
                onAppTap: (int index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                frameWidth: frameWidth,
              ),
            if (selectedIndex == 0)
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

            if (selectedIndex > 0 && selectedIndex <= 13)
              screens.firstWhere((e) => e['index'] == selectedIndex)['widget'],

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

            SizedBox(
              height: 75,
              child: ShowTopData(
                frameWidth: frameWidth,
                frameHeight: frameHeight,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void backButton() {
    return setState(() {
      selectedIndex = 0;
    });
  }
}
