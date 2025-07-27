import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jay_jawalkar/constants/base_app.dart';

class SafariScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;

  const SafariScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<SafariScreen> createState() => _SafariScreenState();
}

class _SafariScreenState extends State<SafariScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final TextEditingController _urlController = TextEditingController();
  final FocusNode _urlFocusNode = FocusNode();

  bool _isLoading = false;
  bool _canGoBack = false;
  bool _canGoForward = false;
  final bool _isSecure = true;
  bool _showTabs = false;
  double _loadingProgress = 0.0;

  String _currentUrl = 'https://www.google.com';
  String _pageTitle = 'Google';

  // Bookmark and History data
  final List<WebPage> _bookmarks = [
    WebPage(title: 'Apple', url: 'https://www.apple.com', favicon: '🍎'),
    WebPage(title: 'GitHub', url: 'https://github.com', favicon: '⚡'),
    WebPage(
      title: 'Stack Overflow',
      url: 'https://stackoverflow.com',
      favicon: '📚',
    ),
    WebPage(title: 'Flutter', url: 'https://flutter.dev', favicon: '💙'),
  ];

  final List<WebPage> _history = [
    WebPage(title: 'Google', url: 'https://www.google.com', favicon: '🔍'),
    WebPage(title: 'YouTube', url: 'https://www.youtube.com', favicon: '📺'),
    WebPage(title: 'Twitter', url: 'https://twitter.com', favicon: '🐦'),
    WebPage(title: 'Reddit', url: 'https://www.reddit.com', favicon: '🤖'),
  ];

  final List<WebPage> _frequentlyVisited = [
    WebPage(title: 'Gmail', url: 'https://mail.google.com', favicon: '📧'),
    WebPage(title: 'Maps', url: 'https://maps.google.com', favicon: '🗺️'),
    WebPage(title: 'News', url: 'https://news.google.com', favicon: '📰'),
    WebPage(title: 'Drive', url: 'https://drive.google.com', favicon: '💾'),
  ];

  int _tabCount = 3;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _urlController.text = _currentUrl;
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _urlController.dispose();
    _urlFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseAppScreen(
      frameHeight: widget.frameHeight,
      frameWidth: widget.frameWidth,
      frameAspectRatio: widget.frameAspectRatio,
      title: '',
      onBack: widget.onBack,
      child: _buildSafariContent(),
    );
  }

  Widget _buildSafariContent() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Column(
        children: [
          // Top Bar with URL and controls
          _buildTopBar(),

          // Loading Progress Bar
          if (_isLoading) _buildProgressBar(),

          // Main Content
          Expanded(child: _showTabs ? _buildTabsView() : _buildWebView()),

          // Bottom Navigation Bar
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            // Back Button
            IconButton(
              icon: Icon(
                Icons.arrow_back_ios,
                color: _canGoBack ? Colors.blue : Colors.grey,
                size: 20,
              ),
              onPressed: _canGoBack ? _goBack : null,
            ),

            // Forward Button
            IconButton(
              icon: Icon(
                Icons.arrow_forward_ios,
                color: _canGoForward ? Colors.blue : Colors.grey,
                size: 20,
              ),
              onPressed: _canGoForward ? _goForward : null,
            ),

            // URL Bar
            Expanded(
              child: GestureDetector(
                onTap: () {
                  _urlFocusNode.requestFocus();
                },
                child: Container(
                  height: 36,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _isSecure ? Icons.lock : Icons.info_outline,
                        color: _isSecure ? Colors.grey : Colors.orange,
                        size: 16,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _urlController,
                          focusNode: _urlFocusNode,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Search or enter website name',
                            isDense: true,
                          ),
                          style: const TextStyle(fontSize: 16),
                          onSubmitted: _navigateToUrl,
                        ),
                      ),
                      if (_isLoading)
                        GestureDetector(
                          onTap: _stopLoading,
                          child: const Icon(
                            Icons.close,
                            size: 16,
                            color: Colors.grey,
                          ),
                        )
                      else
                        GestureDetector(
                          onTap: _refresh,
                          child: const Icon(
                            Icons.refresh,
                            size: 16,
                            color: Colors.grey,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),

            // Share Button
            IconButton(
              icon: const Icon(Icons.share, color: Colors.blue, size: 20),
              onPressed: _showShareSheet,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return LinearProgressIndicator(
      value: _loadingProgress,
      backgroundColor: Colors.grey[200],
      valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
      minHeight: 2,
    );
  }

  Widget _buildWebView() {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Simulated Web Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: _buildWebContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWebContent() {
    if (_currentUrl.contains('google.com')) {
      return _buildGooglePage();
    } else if (_currentUrl.contains('apple.com')) {
      return _buildApplePage();
    } else if (_currentUrl.contains('github.com')) {
      return _buildGitHubPage();
    } else {
      return _buildDefaultPage();
    }
  }

  Widget _buildGooglePage() {
    return Column(
      children: [
        const SizedBox(height: 100),
        // Google Logo
        const Text(
          'Google',
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.w300,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 30),

        // Search Bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Row(
            children: [
              Icon(Icons.search, color: Colors.grey),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Search Google or type a URL',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
              Icon(Icons.mic, color: Colors.blue),
            ],
          ),
        ),

        const SizedBox(height: 30),

        // Quick Links
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildQuickLink('Images', Icons.image, Colors.green),
            _buildQuickLink('News', Icons.article, Colors.red),
            _buildQuickLink('Maps', Icons.map, Colors.orange),
            _buildQuickLink('YouTube', Icons.play_circle, Colors.red),
          ],
        ),
      ],
    );
  }

  Widget _buildApplePage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Apple Header
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black, Colors.grey[800]!],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('🍎', style: TextStyle(fontSize: 48)),
                SizedBox(height: 16),
                Text(
                  'Think Different',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 30),

        const Text(
          'Latest Products',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 20),

        // Products Grid
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          children: [
            _buildProductCard('iPhone 15 Pro', 'From ₹134,900', '📱'),
            _buildProductCard('MacBook Air', 'From ₹114,900', '💻'),
            _buildProductCard('iPad Pro', 'From ₹81,900', '📱'),
            _buildProductCard('Apple Watch', 'From ₹41,900', '⌚'),
          ],
        ),
      ],
    );
  }

  Widget _buildGitHubPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // GitHub Header
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            children: [
              Text('⚡', style: TextStyle(fontSize: 32)),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'GitHub',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Where the world builds software',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 30),

        const Text(
          'Trending Repositories',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 16),

        // Repository List
        ...[
          'flutter/flutter',
          'microsoft/vscode',
          'facebook/react',
          'tensorflow/tensorflow',
        ].map((repo) => _buildRepoItem(repo)),
      ],
    );
  }

  Widget _buildDefaultPage() {
    return Column(
      children: [
        const SizedBox(height: 50),
        const Icon(Icons.language, size: 64, color: Colors.grey),
        const SizedBox(height: 20),
        Text(
          'Welcome to $_pageTitle',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Text(
          'This is a simulated web page for $_currentUrl',
          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 30),

        // Frequently Visited
        const Text(
          'Frequently Visited',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),

        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 3,
          children:
              _frequentlyVisited
                  .map((page) => _buildFrequentlyVisitedItem(page))
                  .toList(),
        ),
      ],
    );
  }

  Widget _buildQuickLink(String title, IconData icon, Color color) {
    return GestureDetector(
      onTap: () => _navigateToUrl(title.toLowerCase()),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildProductCard(String name, String price, String emoji) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 32)),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(price, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildRepoItem(String repo) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.folder, color: Colors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  repo,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const Text(
                  'Open source repository',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          const Icon(Icons.star_border, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildFrequentlyVisitedItem(WebPage page) {
    return GestureDetector(
      onTap: () => _navigateToUrl(page.url),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Text(page.favicon, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                page.title,
                style: const TextStyle(fontSize: 14),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabsView() {
    return Container(
      color: Colors.grey[100],
      child: Column(
        children: [
          // Tabs Header
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(
                  '$_tabCount Tabs',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.blue),
                  onPressed: _addNewTab,
                ),
              ],
            ),
          ),

          // Tab Cards
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildTabCard('Google', 'https://www.google.com', true),
                _buildTabCard('Apple', 'https://www.apple.com', false),
                _buildTabCard('GitHub', 'https://github.com', false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabCard(String title, String url, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      height: 200,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive ? Colors.blue : Colors.grey[300]!,
          width: isActive ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Tab Header
          Container(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Icon(Icons.language, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
                GestureDetector(
                  onTap: () => _closeTab(title),
                  child: const Icon(Icons.close, size: 20, color: Colors.grey),
                ),
              ],
            ),
          ),

          // Tab Content Preview
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    color: Colors.grey,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 1,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildBottomBarButton(
              Icons.book,
              'Bookmarks',
              () => _showBookmarks(),
            ),
            _buildBottomBarButton(
              Icons.history,
              'History',
              () => _showHistory(),
            ),
            _buildBottomBarButton(Icons.tab, 'Tabs', () {
              setState(() {
                _showTabs = !_showTabs;
              });
            }, badge: _tabCount.toString()),
            _buildBottomBarButton(
              Icons.more_horiz,
              'More',
              () => _showMoreOptions(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBarButton(
    IconData icon,
    String label,
    VoidCallback onTap, {
    String? badge,
  }) {
    return GestureDetector(
      onTap: () {
        onTap();
        HapticFeedback.lightImpact();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: Stack(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.blue, size: 24),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: const TextStyle(color: Colors.blue, fontSize: 10),
                ),
              ],
            ),
            if (badge != null)
              Positioned(
                right: 0,
                top: -2,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    badge,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Navigation Methods
  void _navigateToUrl(String url) {
    setState(() {
      _isLoading = true;
      _loadingProgress = 0.0;
    });

    // Simulate loading
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        _loadingProgress = 0.3;
      });
    });

    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        _loadingProgress = 0.7;
      });
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _currentUrl = url.startsWith('http') ? url : 'https://$url';
        _pageTitle = _extractTitleFromUrl(_currentUrl);
        _urlController.text = _currentUrl;
        _isLoading = false;
        _loadingProgress = 1.0;
        _canGoBack = true;
        _showTabs = false;
        _urlFocusNode.unfocus();
      });
    });
  }

  String _extractTitleFromUrl(String url) {
    if (url.contains('google.com')) return 'Google';
    if (url.contains('apple.com')) return 'Apple';
    if (url.contains('github.com')) return 'GitHub';
    if (url.contains('youtube.com')) return 'YouTube';
    return 'Web Page';
  }

  void _goBack() {
    setState(() {
      _canGoBack = false;
      _canGoForward = true;
    });
    HapticFeedback.lightImpact();
  }

  void _goForward() {
    setState(() {
      _canGoBack = true;
      _canGoForward = false;
    });
    HapticFeedback.lightImpact();
  }

  void _refresh() {
    setState(() {
      _isLoading = true;
      _loadingProgress = 0.0;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _isLoading = false;
        _loadingProgress = 1.0;
      });
    });
    HapticFeedback.lightImpact();
  }

  void _stopLoading() {
    setState(() {
      _isLoading = false;
    });
    HapticFeedback.lightImpact();
  }

  void _addNewTab() {
    setState(() {
      _tabCount++;
    });
    _showStatusMessage('New tab opened');
  }

  void _closeTab(String title) {
    if (_tabCount > 1) {
      setState(() {
        _tabCount--;
      });
      _showStatusMessage('Tab closed');
    }
  }

  void _showShareSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder:
          (context) => Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildShareOption('Copy Link', Icons.copy),
                          _buildShareOption('Message', Icons.message),
                          _buildShareOption('Mail', Icons.mail),
                          _buildShareOption('More', Icons.more_horiz),
                        ],
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[100],
                          foregroundColor: Colors.black,
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
    );
  }

  Widget _buildShareOption(String title, IconData icon) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        _showStatusMessage('$title selected');
      },
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  void _showBookmarks() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => DraggableScrollableSheet(
            initialChildSize: 0.7,
            minChildSize: 0.5,
            maxChildSize: 0.9,
            builder:
                (context, scrollController) => Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(
                          'Bookmarks',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          controller: scrollController,
                          itemCount: _bookmarks.length,
                          itemBuilder: (context, index) {
                            final bookmark = _bookmarks[index];
                            return ListTile(
                              leading: Text(
                                bookmark.favicon,
                                style: const TextStyle(fontSize: 20),
                              ),
                              title: Text(bookmark.title),
                              subtitle: Text(bookmark.url),
                              onTap: () {
                                Navigator.pop(context);
                                _navigateToUrl(bookmark.url);
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
          ),
    );
  }

  void _showHistory() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => DraggableScrollableSheet(
            initialChildSize: 0.7,
            minChildSize: 0.5,
            maxChildSize: 0.9,
            builder:
                (context, scrollController) => Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(
                          'History',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          controller: scrollController,
                          itemCount: _history.length,
                          itemBuilder: (context, index) {
                            final historyItem = _history[index];
                            return ListTile(
                              leading: Text(
                                historyItem.favicon,
                                style: const TextStyle(fontSize: 20),
                              ),
                              title: Text(historyItem.title),
                              subtitle: Text(historyItem.url),
                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.close,
                                  color: Colors.grey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _history.removeAt(index);
                                  });
                                },
                              ),
                              onTap: () {
                                Navigator.pop(context);
                                _navigateToUrl(historyItem.url);
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
          ),
    );
  }

  void _showMoreOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder:
          (context) => Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _buildMoreOption('Add Bookmark', Icons.bookmark_add),
                      _buildMoreOption(
                        'Request Desktop Site',
                        Icons.desktop_mac,
                      ),
                      _buildMoreOption('Find on Page', Icons.search),
                      _buildMoreOption('Print', Icons.print),
                      _buildMoreOption('Settings', Icons.settings),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[100],
                          foregroundColor: Colors.black,
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
    );
  }

  Widget _buildMoreOption(String title, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        _showStatusMessage('$title selected');
      },
    );
  }

  void _showStatusMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.black87,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

// Data Models
class WebPage {
  final String title;
  final String url;
  final String favicon;

  WebPage({required this.title, required this.url, required this.favicon});
}
