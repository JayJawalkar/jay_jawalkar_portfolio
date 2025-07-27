import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:jay_jawalkar/constants/base_app.dart';
import 'package:url_launcher/url_launcher.dart';

class GithubScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;
  const GithubScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<GithubScreen> createState() => _GithubScreenState();
}

class _GithubScreenState extends State<GithubScreen> {
  final String githubUsername = "JayJawalkar";
  int _currentIndex = 0;
  bool isLoading = true;
  Map<String, dynamic>? userData;
  List<dynamic> repos = [];

  @override
  void initState() {
    super.initState();
    fetchGitHubData();
  }

  Future<void> fetchGitHubData() async {
    setState(() {
      isLoading = true;
    });
    try {
      final userRes = await http.get(
        Uri.parse('https://api.github.com/users/$githubUsername'),
      );
      final reposRes = await http.get(
        Uri.parse(
          'https://api.github.com/users/$githubUsername/repos?per_page=100',
        ),
      );
      if (userRes.statusCode == 200 && reposRes.statusCode == 200) {
        setState(() {
          userData = json.decode(userRes.body);
          repos = json.decode(reposRes.body);
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BaseAppScreen(
      frameHeight: widget.frameHeight,
      frameWidth: widget.frameWidth,
      frameAspectRatio: widget.frameAspectRatio,
      title: '',
      onBack: widget.onBack,
      child:
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : Column(
                children: [
                  Expanded(
                    child: IndexedStack(
                      index: _currentIndex,
                      children: [_buildHomeContent(), _buildProfileContent()],
                    ),
                  ),
                  _buildBottomNavigation(),
                ],
              ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey[300]!)),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    if (userData == null) {
      return const Center(child: Text("Failed to load data"));
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with search and add buttons
          Row(
            children: [
              const Text(
                'Home',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.search, color: Colors.blue),
                onPressed: () => _launchUrl('https://github.com/search'),
              ),
              IconButton(
                icon: const Icon(Icons.add, color: Colors.blue),
                onPressed: () => _launchUrl('https://github.com/new'),
              ),
              IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
            ],
          ),
          const SizedBox(height: 16),

          // My Work section
          const Text(
            'My Work',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          _buildMenuItem(
            icon: Icons.error_outline,
            color: Colors.green,
            title: 'Issues',
            onTap: () => _launchUrl('https://github.com/issues'),
          ),
          _buildMenuItem(
            icon: Icons.call_merge,
            color: Colors.blue,
            title: 'Pull Requests',
            onTap: () => _launchUrl('https://github.com/pulls'),
          ),
          _buildMenuItem(
            icon: Icons.chat_bubble_outline,
            color: Colors.purple,
            title: 'Discussions',
            onTap: () => _launchUrl('https://github.com/discussions'),
          ),
          _buildMenuItem(
            icon: Icons.view_module,
            color: Colors.grey,
            title: 'Projects',
            onTap:
                () => _launchUrl(
                  'https://github.com/$githubUsername?tab=projects',
                ),
          ),
          _buildMenuItem(
            icon: Icons.folder,
            color: Colors.grey[800]!,
            title: 'Repositories',
            onTap:
                () => _launchUrl(
                  'https://github.com/$githubUsername?tab=repositories',
                ),
          ),
          _buildMenuItem(
            icon: Icons.apartment,
            color: Colors.orange,
            title: 'Organizations',
            onTap:
                () => _launchUrl('https://github.com/settings/organizations'),
          ),
          _buildMenuItem(
            icon: Icons.star,
            color: Colors.amber,
            title: 'Starred',
            onTap:
                () =>
                    _launchUrl('https://github.com/$githubUsername?tab=stars'),
          ),

          const SizedBox(height: 24),

          // Favorites section
          const Text(
            'Favorites',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          if (repos.isNotEmpty) ...[
            _buildFavoriteRepo(repos[0]),
            const SizedBox(height: 8),
            if (repos.length > 1) _buildFavoriteRepo(repos[1]),
          ],

          const SizedBox(height: 24),

          // All Repositories section
          const Text(
            'All Repositories',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          ...repos.map((repo) => _buildRepoListItem(repo)).toList(),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required Color color,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFavoriteRepo(Map<String, dynamic> repo) {
    return InkWell(
      onTap: () => _launchUrl(repo['html_url']),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(userData!['avatar_url'] ?? ''),
              backgroundColor: Colors.grey[200],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${userData!['login']}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  Text(
                    repo['name'] ?? '',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRepoListItem(Map<String, dynamic> repo) {
    return InkWell(
      onTap: () => _launchUrl(repo['html_url']),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.folder, color: Colors.grey, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    repo['name'] ?? '',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
                if (repo['private'] == true)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[400]!),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Private',
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ),
              ],
            ),
            if (repo['description'] != null) ...[
              const SizedBox(height: 8),
              Text(
                repo['description'],
                style: const TextStyle(fontSize: 14, color: Colors.grey),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                if (repo['language'] != null) ...[
                  _buildLanguageDot(repo['language']),
                  const SizedBox(width: 4),
                  Text(repo['language'], style: const TextStyle(fontSize: 12)),
                  const SizedBox(width: 16),
                ],
                const Icon(Icons.star, size: 16, color: Colors.amber),
                const SizedBox(width: 4),
                Text(
                  "${repo['stargazers_count'] ?? 0}",
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(width: 16),
                const Icon(Icons.call_split, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  "${repo['forks_count'] ?? 0}",
                  style: const TextStyle(fontSize: 12),
                ),
                const Spacer(),
                Text(
                  _formatDate(repo['updated_at']),
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileContent() {
    if (userData == null) {
      return const Center(child: Text("Failed to load data"));
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => _launchUrl('https://github.com/$githubUsername'),
                child: CircleAvatar(
                  radius: 32,
                  backgroundImage: NetworkImage(userData!['avatar_url'] ?? ''),
                  backgroundColor: Colors.grey[200],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap:
                          () =>
                              _launchUrl('https://github.com/$githubUsername'),
                      child: Text(
                        userData!['login'] ?? '',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap:
                          () =>
                              _launchUrl('https://github.com/settings/profile'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: const [
                            Icon(
                              Icons.emoji_emotions_outlined,
                              size: 18,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                "Set your status",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            Icon(Icons.edit, size: 16, color: Colors.grey),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                children: [
                  IconButton(
                    icon: const Icon(Icons.share, color: Colors.blue),
                    onPressed:
                        () => _launchUrl('https://github.com/$githubUsername'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.settings, color: Colors.blue),
                    onPressed: () => _launchUrl('https://github.com/settings'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap:
                () => _launchUrl(
                  'https://github.com/$githubUsername?tab=followers',
                ),
            child: Row(
              children: [
                const Icon(Icons.person, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  "${userData!['followers'] ?? 0} followers",
                  style: const TextStyle(fontSize: 14),
                ),
                const Text(" • "),
                Text(
                  "${userData!['following'] ?? 0} following",
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Popular section
          Row(
            children: [
              const Icon(Icons.star, size: 20, color: Colors.grey),
              const SizedBox(width: 8),
              const Text(
                "Popular",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: _buildPopularRepos(),
            ),
          ),
          const SizedBox(height: 16),
          // Stats
          GestureDetector(
            onTap:
                () => _launchUrl(
                  'https://github.com/$githubUsername?tab=repositories',
                ),
            child: _buildStatTile(
              icon: Icons.book,
              color: Colors.grey[800]!,
              label: "Repositories",
              value: userData!['public_repos']?.toString() ?? '0',
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap:
                () => _launchUrl('https://github.com/settings/organizations'),
            child: _buildStatTile(
              icon: Icons.apartment,
              color: Colors.orange,
              label: "Organizations",
              value: "0",
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap:
                () =>
                    _launchUrl('https://github.com/$githubUsername?tab=stars'),
            child: _buildStatTile(
              icon: Icons.star,
              color: Colors.amber,
              label: "Starred",
              value: "0",
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildPopularRepos() {
    final sorted = List<Map<String, dynamic>>.from(repos)..sort(
      (a, b) => (b['stargazers_count'] as int).compareTo(
        a['stargazers_count'] as int,
      ),
    );
    final topRepos = sorted.take(2).toList();
    return topRepos.map((repo) => _repoCard(repo)).toList();
  }

  Widget _repoCard(Map<String, dynamic> repo) {
    return InkWell(
      onTap: () => _launchUrl(repo['html_url']),
      child: Container(
        width: 220,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundImage: NetworkImage(userData!['avatar_url'] ?? ''),
                  backgroundColor: Colors.grey[200],
                ),
                const SizedBox(width: 8),
                Text(
                  userData!['login'] ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              repo['name'] ?? '',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const Spacer(),
            Row(
              children: [
                const Icon(Icons.star, size: 16, color: Colors.amber),
                const SizedBox(width: 4),
                Text(
                  "${repo['stargazers_count'] ?? 0}",
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(width: 12),
                if (repo['language'] != null) ...[
                  _buildLanguageDot(repo['language']),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      repo['language'] ?? '',
                      style: const TextStyle(fontSize: 13),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageDot(String? language) {
    final color = _languageColor(language);
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Color _languageColor(String? language) {
    switch (language) {
      case "Dart":
        return Colors.blue;
      case "C++":
        return Colors.pink;
      case "Java":
        return Colors.brown;
      case "Python":
        return Colors.green;
      case "JavaScript":
        return Colors.yellow;
      case "TypeScript":
        return Colors.blue[700]!;
      case "HTML":
        return Colors.orange;
      case "CSS":
        return Colors.blue[300]!;
      case "Ruby":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildStatTile({
    required IconData icon,
    required Color color,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            padding: const EdgeInsets.all(6),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return '';
    try {
      final date = DateTime.parse(dateStr);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays > 365) {
        return '${(difference.inDays / 365).floor()}y ago';
      } else if (difference.inDays > 30) {
        return '${(difference.inDays / 30).floor()}mo ago';
      } else if (difference.inDays > 0) {
        return '${difference.inDays}d ago';
      } else if (difference.inHours > 0) {
        return '${difference.inHours}h ago';
      } else {
        return '${difference.inMinutes}m ago';
      }
    } catch (e) {
      return '';
    }
  }

}
