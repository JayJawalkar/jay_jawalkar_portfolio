import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:jay_jawalkar/constants/appstore_constatns.dart';
import 'package:jay_jawalkar/constants/base_app.dart';
import 'package:jay_jawalkar/constants/constant_widget.dart';
import 'package:jay_jawalkar/constants/constants.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

class AppstoreScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;
  const AppstoreScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<AppstoreScreen> createState() => _AppstoreScreenState();
}

class _AppstoreScreenState extends State<AppstoreScreen> {
  final List<dynamic> img = [
    AppstoreConstatns.home,
    AppstoreConstatns.game_list,
    AppstoreConstatns.game_card,
    AppstoreConstatns.game_result,
    AppstoreConstatns.game_detailed_result,
    AppstoreConstatns.premium_plan,
  ];

  final List<dynamic> img2 = [
    AppstoreConstatns.homeDiet,
    AppstoreConstatns.diet,
    AppstoreConstatns.dietPlan,
    AppstoreConstatns.premiumDiet,
    AppstoreConstatns.progress,
    AppstoreConstatns.water,
    AppstoreConstatns.waterProgress,
    AppstoreConstatns.waterRem,
  ];

  final Uri _therophonobotUrl = Uri.parse(
    'https://play.google.com/store/apps/details?id=com.jay_jawalkar.therophonobot',
  );
  final Uri _truediet4meUrl = Uri.parse(
    'https://play.google.com/store/apps/details?id=com.jay_jawalkar.truediet4me',
  );

  // App descriptions
  final String _therophonobotDesc =
      'A speech therapy app designed to help users improve their pronunciation and speech clarity through interactive exercises.';

  final String _truediet4meDesc =
      'A personalized diet and lifestyle app that helps users track their nutrition, set goals, and maintain a healthy lifestyle.';

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  void _shareAppLink(String appName, Uri url) {
    Share.share(
      'Check out $appName on App Store: $url',
      subject: 'Great app for you!',
    );
  }

  bool isSelected = false;
  int selectedIndex = 0;
  final List<String> _tabLabels = [
    'Today',
    'Games',
    'Apps',
    'Arcade',
    'Search',
  ];
  int _currentTabIndex = 2; // 'Apps' tab selected by default

  @override
  Widget build(BuildContext context) {
    return BaseAppScreen(
      frameHeight: widget.frameHeight,
      frameWidth: widget.frameWidth,
      frameAspectRatio: widget.frameAspectRatio,
      title:
          isSelected
              ? (selectedIndex == 1 ? 'Therophonobot' : 'Truediet4me')
              : 'App Store',
      onBack: () {
        if (isSelected) {
          setState(() {
            isSelected = false;
          });
        } else {
          widget.onBack();
        }
      },
      color: Colors.white,
      child: isSelected ? _buildAppDetailView() : _buildAppListView(),
    );
  }

  Widget _buildAppListView() {
    return Column(
      children: [
        _buildAppStoreTabs(),
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader('Apps by Jay Jawalkar'),
                  const SizedBox(height: 15),
                  _applicationOverviewinList(
                    onTap: () {
                      setState(() {
                        isSelected = true;
                        selectedIndex = 1;
                      });
                    },
                    appName: 'Therophonobot',
                    appTag: 'Speech Therapy',
                    image: Constants.therophonobot,
                    appUrl: _therophonobotUrl,
                    shareCallback:
                        () => _shareAppLink('Therophonobot', _therophonobotUrl),
                    context: context,
                  ),
                  Divider(color: Colors.grey.shade200, thickness: 1.0),
                  _applicationOverviewinList(
                    onTap: () {
                      setState(() {
                        isSelected = true;
                        selectedIndex = 2;
                      });
                    },
                    appName: 'Truediet4me',
                    appTag: 'Diet, Lifestyle',
                    image: Constants.truediet4me,
                    appUrl: _truediet4meUrl,
                    shareCallback:
                        () => _shareAppLink('Truediet4me', _truediet4meUrl),
                    context: context,
                  ),
                  const SizedBox(height: 20),
                  _buildSectionHeader('Featured Apps'),
                  const SizedBox(height: 15),
                  _buildFeaturedApps(),
                  const SizedBox(height: 15),
                  customContainer(
                    bRadius: 12,
                    vPadding: 10,
                    hPadding: 15,
                    borderColor: Colors.grey.shade200,
                    child: Text(
                      'These applications are available on the App Store',
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        _buildBottomTabBar(),
      ],
    );
  }

  Widget _buildAppDetailView() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAppHeader(),
            const SizedBox(height: 20),
            _buildRatingsRow(),
            const SizedBox(height: 20),
            _imageBuilder(context: context),
            const SizedBox(height: 20),
            _buildAppDescription(),
            const SizedBox(height: 15),
            _buildFeaturesList(),
            const SizedBox(height: 20),
            _buildInformationSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            selectedIndex == 1
                ? Constants.therophonobot
                : Constants.truediet4me,
            height: 100,
            width: 100,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                selectedIndex == 1 ? 'Therophonobot' : 'Truediet4me',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              Text(
                selectedIndex == 1 ? 'Speech Therapy' : 'Diet, Lifestyle',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  _getButton(
                    onTap:
                        () => _launchUrl(
                          selectedIndex == 1
                              ? _therophonobotUrl
                              : _truediet4meUrl,
                        ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed:
                        () => _shareAppLink(
                          selectedIndex == 1 ? 'Therophonobot' : 'Truediet4me',
                          selectedIndex == 1
                              ? _therophonobotUrl
                              : _truediet4meUrl,
                        ),
                    icon: Icon(CupertinoIcons.share, color: Colors.blue),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRatingsRow() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey.shade200),
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _ratings(title: '5000 ratings', body: '4.8', isIcon: true),
          _verticalDivider(),
          _ratings(
            title: 'AGE',
            body: '3+',
            isIcon: false,
            bottom: 'Years old',
          ),
          _verticalDivider(),
          _ratings(
            title: 'DEVELOPER',
            body: 'Jay',
            isIcon: false,
            bottom: 'Jawalkar',
          ),
        ],
      ),
    );
  }

  Widget _buildAppDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About This App',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          selectedIndex == 1 ? _therophonobotDesc : _truediet4meDesc,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey.shade800,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturesList() {
    final List<String> features =
        selectedIndex == 1
            ? [
              'Interactive Speech Exercises',
              'Progress Tracking',
              'Voice Recognition',
              'Customizable Difficulty',
            ]
            : [
              'Personalized Diet Plans',
              'Water Intake Tracking',
              'Progress Charts',
              'Goal Setting',
            ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Features',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ...features
            .map(
              (feature) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0),
                child: Row(
                  children: [
                    Icon(
                      CupertinoIcons.checkmark_circle_fill,
                      size: 18,
                      color: Colors.blue,
                    ),
                    const SizedBox(width: 10),
                    Text(feature, style: TextStyle(fontSize: 10)),
                  ],
                ),
              ),
            )
            .toList(),
      ],
    );
  }

  Widget _buildInformationSection() {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoRow('Developer', 'Jay Jawalkar'),
          _buildInfoRow('Size', '45.2 MB'),
          _buildInfoRow(
            'Category',
            selectedIndex == 1 ? 'Education, Health' : 'Health & Fitness',
          ),
          _buildInfoRow('Compatibility', 'iOS 14.0 or later'),
          _buildInfoRow('Languages', 'English'),
          _buildInfoRow('Age Rating', '3+'),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              title,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
            ),
          ),
          Expanded(child: Text(value, style: TextStyle(fontSize: 10))),
        ],
      ),
    );
  }

  Widget _buildAppStoreTabs() {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: SizedBox(
        height: 40,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: _tabLabels.length,
          itemBuilder: (context, index) {
            final isSelected = index == _currentTabIndex;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _currentTabIndex = index;
                  });
                },
                child: Column(
                  children: [
                    Text(
                      _tabLabels[index],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected ? Colors.blue : Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 2,
                      width: 40,
                      color: isSelected ? Colors.blue : Colors.transparent,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
        Text(
          'See All',
          style: TextStyle(
            fontSize: 10,
            color: Colors.blue,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedApps() {
    return Container(
      height: 200,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildFeaturedAppCard('Therophonobot', Constants.therophonobot),
          _buildFeaturedAppCard('Truediet4me', Constants.truediet4me),
        ],
      ),
    );
  }

  Widget _buildFeaturedAppCard(String appName, String imagePath) {
    return Container(
      width: 250,
      margin: EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imagePath,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  appName,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
                _getButtonSmall(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomTabBar() {
    final List<IconData> icons = [
      CupertinoIcons.today,
      CupertinoIcons.game_controller,
      CupertinoIcons.app,
      CupertinoIcons.gamecontroller,
      CupertinoIcons.search,
    ];

    return Container(
      height: 60,
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(
          _tabLabels.length,
          (index) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icons[index],
                color: index == _currentTabIndex ? Colors.blue : Colors.grey,
              ),
              const SizedBox(height: 4),
              Text(
                _tabLabels[index],
                style: TextStyle(
                  fontSize: 10,
                  color: index == _currentTabIndex ? Colors.blue : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _verticalDivider() {
    return Container(height: 40, width: 1, color: Colors.grey.shade200);
  }

  Widget _getButtonSmall() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        'GET',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    );
  }

  // Your existing widget methods below with some modifications
  Widget _applicationOverviewinList({
    required VoidCallback onTap,
    required String appName,
    required String appTag,
    required String image,
    required Uri appUrl,
    required BuildContext context,
    required VoidCallback shareCallback,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(image, height: 75, width: 75),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    appName,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    appTag,
                    style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
                  ),
                  Row(
                    children: [
                      _stars(),
                      SizedBox(width: 5),
                      Text(
                        '(4.8)',
                        style: TextStyle(
                          fontSize: 8,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            _getButton(onTap: () => _launchUrl(appUrl)),
          ],
        ),
      ),
    );
  }

  Widget _getButton({required VoidCallback onTap}) {
    return customContainer(
      onTap: onTap,
      bRadius: 20,
      vPadding: 5,
      hPadding: 15,
      containerColor: Colors.grey.shade200,
      child: Text(
        'GET',
        style: TextStyle(
          fontSize: 10,
          color: Colors.blue,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _ratings({
    required String title,
    required String body,
    String? bottom,
    required bool isIcon,
  }) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
        ),
        Text(body, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        isIcon == true
            ? SizedBox(height: 20, child: _stars())
            : Text(
              bottom ?? '',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
      ],
    );
  }

  Widget _stars() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        5,
        (index) => Icon(
          CupertinoIcons.star_fill,
          size: 10,
          color: Colors.grey.shade400,
        ),
      ),
    );
  }

  Widget _imageBuilder({required BuildContext context}) {
    final size = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10.0),
          child: Text(
            'Screenshots',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: size.height * 0.42,
          width: double.infinity,
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(
              dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse},
            ),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: selectedIndex == 1 ? img.length : img2.length,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  margin: EdgeInsets.only(right: 10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      selectedIndex == 1 ? img[index] : img2[index],
                      width: 180,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
