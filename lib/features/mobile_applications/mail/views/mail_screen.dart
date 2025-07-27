import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jay_jawalkar/constants/base_app.dart';
import 'package:url_launcher/url_launcher.dart';

class MailScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;

  const MailScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<MailScreen> createState() => _MailScreenState();
}

class _MailScreenState extends State<MailScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _toController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();

  bool _isComposing = false;
  bool _isSearching = false;
  String _selectedMailbox = 'Inbox';

  // Your email for receiving messages
  final String _myEmail = 'jay.jawalkar@gmail.com';

  // Sample email data
  final List<Email> _emails = [
    Email(
      id: '1',
      sender: 'Apple',
      senderEmail: 'noreply@apple.com',
      subject: 'Your App Store Receipt',
      preview:
          'Thank you for your purchase. Here is your receipt for your recent App Store transaction...',
      body:
          'Dear Jay,\n\nThank you for your purchase from the App Store. Here are the details of your transaction:\n\nApp: Xcode\nPrice: Free\nDate: Today\n\nBest regards,\nThe App Store Team',
      time: '2:30 PM',
      isRead: false,
      isStarred: true,
      hasAttachment: false,
      priority: EmailPriority.normal,
      avatar: '🍎',
    ),
    Email(
      id: '2',
      sender: 'GitHub',
      senderEmail: 'notifications@github.com',
      subject: 'New follower on GitHub',
      preview:
          'Someone started following you on GitHub. Check out their profile and repositories...',
      body:
          'Hi Jay,\n\nYou have a new follower on GitHub! They seem interested in your Flutter projects. Check out their profile to see if you want to follow them back.\n\nHappy coding!\nGitHub Team',
      time: '1:15 PM',
      isRead: true,
      isStarred: false,
      hasAttachment: false,
      priority: EmailPriority.normal,
      avatar: '⚡',
    ),
    Email(
      id: '3',
      sender: 'LinkedIn',
      senderEmail: 'messages-noreply@linkedin.com',
      subject: 'You have 5 new profile views',
      preview:
          'Your profile is getting attention! See who viewed your profile this week...',
      body:
          'Hello Jay,\n\nYour LinkedIn profile has been viewed 5 times this week. This is a great opportunity to connect with new professionals in your field.\n\nBest,\nLinkedIn Team',
      time: '11:30 AM',
      isRead: true,
      isStarred: false,
      hasAttachment: false,
      priority: EmailPriority.low,
      avatar: '💼',
    ),
    Email(
      id: '4',
      sender: 'Flutter Dev',
      senderEmail: 'news@flutter.dev',
      subject: 'Flutter 3.16 is now available!',
      preview:
          'The latest version of Flutter is here with amazing new features and improvements...',
      body:
          'Hi Flutter Developers,\n\nWe are excited to announce Flutter 3.16! This release includes:\n\n• Performance improvements\n• New widgets\n• Better tooling\n• Enhanced web support\n\nUpdate today!\n\nFlutter Team',
      time: 'Yesterday',
      isRead: false,
      isStarred: true,
      hasAttachment: true,
      priority: EmailPriority.high,
      avatar: '💙',
    ),
    Email(
      id: '5',
      sender: 'Stack Overflow',
      senderEmail: 'noreply@stackoverflow.com',
      subject: 'Your question received an answer',
      preview:
          'Someone answered your Flutter question about state management...',
      body:
          'Hi Jay,\n\nGreat news! Your question about Flutter state management has received a detailed answer. The community member provided code examples and best practices.\n\nCheck it out!\nStack Overflow Team',
      time: 'Yesterday',
      isRead: true,
      isStarred: false,
      hasAttachment: false,
      priority: EmailPriority.normal,
      avatar: '📚',
    ),
  ];

  final List<String> _mailboxes = [
    'Inbox',
    'Sent',
    'Drafts',
    'Trash',
    'Archive',
    'Spam',
  ];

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
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _searchController.dispose();
    _toController.dispose();
    _subjectController.dispose();
    _bodyController.dispose();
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
      child: _buildMailContent(),
    );
  }

  Widget _buildMailContent() {
    if (_isComposing) {
      return _buildComposeScreen();
    }

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Column(
        children: [
          _buildTopBar(),
          if (_isSearching) _buildSearchBar(),
          _buildMailboxSelector(),
          Expanded(child: _buildEmailList()),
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
            color: Colors.black.withOpacity(0.05),
            blurRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            if (_isSearching)
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.blue),
                onPressed: () {
                  setState(() {
                    _isSearching = false;
                    _searchController.clear();
                  });
                },
              )
            else
              const Text(
                'Mail',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            const Spacer(),
            if (!_isSearching) ...[
              IconButton(
                icon: const Icon(Icons.search, color: Colors.blue),
                onPressed: () {
                  setState(() {
                    _isSearching = true;
                  });
                },
              ),
              IconButton(
                icon: const Icon(Icons.more_horiz, color: Colors.blue),
                onPressed: _showMoreOptions,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey[50],
      child: TextField(
        controller: _searchController,
        autofocus: true,
        decoration: InputDecoration(
          hintText: 'Search Mail',
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon:
              _searchController.text.isNotEmpty
                  ? IconButton(
                    icon: const Icon(Icons.clear, color: Colors.grey),
                    onPressed: () {
                      _searchController.clear();
                      setState(() {});
                    },
                  )
                  : null,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
        onChanged: (value) => setState(() {}),
      ),
    );
  }

  Widget _buildMailboxSelector() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _mailboxes.length,
              itemBuilder: (context, index) {
                final mailbox = _mailboxes[index];
                final isSelected = _selectedMailbox == mailbox;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedMailbox = mailbox;
                    });
                    HapticFeedback.lightImpact();
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 16),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.blue : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        mailbox,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey[600],
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmailList() {
    List<Email> filteredEmails = _emails;

    if (_searchController.text.isNotEmpty) {
      filteredEmails =
          _emails
              .where(
                (email) =>
                    email.sender.toLowerCase().contains(
                      _searchController.text.toLowerCase(),
                    ) ||
                    email.subject.toLowerCase().contains(
                      _searchController.text.toLowerCase(),
                    ) ||
                    email.preview.toLowerCase().contains(
                      _searchController.text.toLowerCase(),
                    ),
              )
              .toList();
    }

    return ListView.builder(
      itemCount: filteredEmails.length,
      itemBuilder: (context, index) {
        final email = filteredEmails[index];
        return _buildEmailTile(email);
      },
    );
  }

  Widget _buildEmailTile(Email email) {
    return Dismissible(
      key: Key(email.id),
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        setState(() {
          _emails.remove(email);
        });
        _showStatusMessage('Email deleted');
      },
      child: Container(
        decoration: BoxDecoration(
          color: email.isRead ? Colors.white : Colors.blue[50],
          border: Border(
            bottom: BorderSide(color: Colors.grey[200]!, width: 0.5),
          ),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          leading: Stack(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: Colors.grey[300],
                child: Text(email.avatar, style: const TextStyle(fontSize: 20)),
              ),
              if (!email.isRead)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  email.sender,
                  style: TextStyle(
                    fontWeight:
                        email.isRead ? FontWeight.normal : FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (email.hasAttachment)
                    const Icon(Icons.attach_file, size: 16, color: Colors.grey),
                  if (email.isStarred)
                    const Icon(Icons.star, size: 16, color: Colors.orange),
                  const SizedBox(width: 8),
                  Text(
                    email.time,
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text(
                email.subject,
                style: TextStyle(
                  fontWeight:
                      email.isRead ? FontWeight.normal : FontWeight.w600,
                  fontSize: 15,
                  color: Colors.black87,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                email.preview,
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          onTap: () => _openEmail(email),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildBottomBarButton('Refresh', Icons.refresh, _refreshEmails),
            _buildBottomBarButton('Email Jay', Icons.launch, _launchEmailToJay),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBarButton(
    String label,
    IconData icon,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: () {
        onTap();
        HapticFeedback.lightImpact();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComposeScreen() {
    return SlideTransition(
      position: _slideAnimation,
      child: Container(
        color: Colors.white,
        child: Column(children: [_buildComposeHeader(), _buildComposeForm()]),
      ),
    );
  }

  Widget _buildComposeHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            TextButton(
              onPressed: _cancelCompose,
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.blue, fontSize: 16),
              ),
            ),
            const Spacer(),
            const Text(
              'New Message',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const Spacer(),
            TextButton(
              onPressed: _sendEmail,
              child: const Text(
                'Send',
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComposeForm() {
    return Expanded(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildComposeField('To:', _toController, 'Recipient email'),
            const Divider(height: 1),
            _buildComposeField('Subject:', _subjectController, 'Email subject'),
            const Divider(height: 1),
            const SizedBox(height: 16),
            TextField(
              controller: _bodyController,
              maxLines: null,
              minLines: 10,
              decoration: const InputDecoration(
                hintText: 'Compose your message...',
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComposeField(
    String label,
    TextEditingController controller,
    String hint,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }


  void _composeToJay() {
    setState(() {
      _isComposing = true;
      _toController.text = _myEmail;
      _subjectController.text = 'Hello Jay!';
      _bodyController.text =
          'Hi Jay,\n\n'
          'I hope this email finds you well. I wanted to reach out to you from your portfolio app.\n\n'
          'Best regards';
    });
  }

  void _cancelCompose() {
    if (_toController.text.isNotEmpty ||
        _subjectController.text.isNotEmpty ||
        _bodyController.text.isNotEmpty) {
      _showDiscardDialog();
    } else {
      setState(() {
        _isComposing = false;
      });
    }
  }

  void _sendEmail() {
    if (_toController.text.isEmpty) {
      _showStatusMessage('Please enter recipient email');
      return;
    }

    if (_subjectController.text.isEmpty) {
      _showStatusMessage('Please enter subject');
      return;
    }

    // Create new email
    final newEmail = Email(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      sender: 'Me',
      senderEmail: 'me@example.com',
      subject: _subjectController.text,
      preview:
          _bodyController.text.length > 100
              ? '${_bodyController.text.substring(0, 100)}...'
              : _bodyController.text,
      body: _bodyController.text,
      time: 'Just now',
      isRead: true,
      isStarred: false,
      hasAttachment: false,
      priority: EmailPriority.normal,
      avatar: '📧',
    );

    setState(() {
      _emails.insert(0, newEmail);
      _isComposing = false;
      _selectedMailbox = 'Sent';
    });

    _showStatusMessage('Email sent successfully!');
    HapticFeedback.mediumImpact();
  }

  void _openEmail(Email email) {
    setState(() {
      email.isRead = true;
    });

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => DraggableScrollableSheet(
            initialChildSize: 0.9,
            minChildSize: 0.5,
            maxChildSize: 0.95,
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
                      // Handle bar
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),

                      // Email header
                      Container(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 25,
                                  backgroundColor: Colors.grey[300],
                                  child: Text(
                                    email.avatar,
                                    style: const TextStyle(fontSize: 20),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        email.sender,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        email.senderEmail,
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(
                                    email.isStarred
                                        ? Icons.star
                                        : Icons.star_border,
                                    color:
                                        email.isStarred
                                            ? Colors.orange
                                            : Colors.grey,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      email.isStarred = !email.isStarred;
                                    });
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              email.subject,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              email.time,
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Email body
                      Expanded(
                        child: SingleChildScrollView(
                          controller: scrollController,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            email.body,
                            style: const TextStyle(fontSize: 16, height: 1.5),
                          ),
                        ),
                      ),

                      // Action buttons
                      Container(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.pop(context);
                                  _replyToEmail(email);
                                },
                                icon: const Icon(Icons.reply),
                                label: const Text('Reply'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.pop(context);
                                  _forwardEmail(email);
                                },
                                icon: const Icon(Icons.forward),
                                label: const Text('Forward'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey[600],
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
          ),
    );
  }

  void _replyToEmail(Email email) {
    setState(() {
      _isComposing = true;
      _toController.text = email.senderEmail;
      _subjectController.text = 'Re: ${email.subject}';
      _bodyController.text =
          '\n\n\n--- Original Message ---\nFrom: ${email.sender}\nSubject: ${email.subject}\n\n${email.body}';
    });
  }

  void _forwardEmail(Email email) {
    setState(() {
      _isComposing = true;
      _toController.clear();
      _subjectController.text = 'Fwd: ${email.subject}';
      _bodyController.text =
          '\n\n\n--- Forwarded Message ---\nFrom: ${email.sender}\nSubject: ${email.subject}\n\n${email.body}';
    });
  }

  void _refreshEmails() {
    _showStatusMessage('Refreshing emails...');
    HapticFeedback.lightImpact();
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
                      _buildMoreOption('Select All', Icons.select_all),
                      _buildMoreOption(
                        'Mark All as Read',
                        Icons.mark_email_read,
                      ),
                      _buildMoreOption('Settings', Icons.settings),
                      _buildMoreOption('Help', Icons.help_outline),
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

  void _showDiscardDialog() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Discard Draft?'),
            content: const Text('Your message will be lost if you discard it.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Keep Editing'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    _isComposing = false;
                  });
                },
                child: const Text(
                  'Discard',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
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

  Future<void> _launchEmailToJay() async {
    final String subject = Uri.encodeComponent('Hello Jay!');
    final String body = Uri.encodeComponent(
      'Hi Jay,\n\n'
      'I hope this email finds you well. I wanted to reach out to you from your portfolio app.\n\n'
      'Best regards',
    );

    // Try to launch Gmail first
    final Uri gmailUri = Uri.parse(
      'googlegmail://co?to=$_myEmail&subject=$subject&body=$body',
    );

    // Generic email URI
    final Uri emailUri = Uri.parse(
      'mailto:$_myEmail?subject=$subject&body=$body',
    );

    try {
      // First try Gmail app
      if (await canLaunchUrl(gmailUri)) {
        await launchUrl(gmailUri);
        _showStatusMessage('Opening Gmail...');
      }
      // Then try default mail app
      else if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
        _showStatusMessage('Opening Mail app...');
      }
      // If neither works, show compose screen as fallback
      else {
        _composeToJay();
        _showStatusMessage('Mail app not available, using in-app composer');
      }

      HapticFeedback.mediumImpact();
    } catch (e) {
      // Fallback to in-app composer
      _composeToJay();
      _showStatusMessage('Opening in-app composer');
    }
  }

}

// Data Models
class Email {
  final String id;
  final String sender;
  final String senderEmail;
  final String subject;
  final String preview;
  final String body;
  final String time;
  bool isRead;
  bool isStarred;
  final bool hasAttachment;
  final EmailPriority priority;
  final String avatar;

  Email({
    required this.id,
    required this.sender,
    required this.senderEmail,
    required this.subject,
    required this.preview,
    required this.body,
    required this.time,
    this.isRead = false,
    this.isStarred = false,
    this.hasAttachment = false,
    this.priority = EmailPriority.normal,
    required this.avatar,
  });
}

enum EmailPriority { low, normal, high }
