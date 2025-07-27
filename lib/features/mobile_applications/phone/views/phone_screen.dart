import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jay_jawalkar/constants/base_app.dart';

class PhoneScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;

  const PhoneScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<PhoneScreen> createState() => _PhoneScreenState();
}

class _PhoneScreenState extends State<PhoneScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _dialAnimationController;
  late Animation<double> _scaleAnimation;

  String _dialedNumber = '';
  bool _isCallActive = false;
  DateTime? _callStartTime;

  // Your personal number
  final String _myNumber = '+91 9730516224';

  // Sample contacts and call history
  final List<Contact> _favorites = [
    Contact(
      name: 'Jay Jawalkar',
      number: '+91 9730516224',
      avatar: '👨‍💻',
      isMyNumber: true,
    ),
  ];

  final List<Contact> _recentCalls = [
    Contact(
      name: 'Jay Jawalkar',
      number: '+91 9730516224',
      avatar: '👨‍💻',
      callType: CallType.outgoing,
      time: '2 min ago',
      isMyNumber: true,
    ),
  ];

  final List<Contact> _allContacts = [
    Contact(
      name: 'Jay Jawalkar',
      number: '+91 9730516224',
      avatar: '👨‍💻',
      isMyNumber: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _dialAnimationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(
        parent: _dialAnimationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _dialAnimationController.dispose();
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
      child: _buildPhoneContent(),
    );
  }

  Widget _buildPhoneContent() {
    if (_isCallActive) {
      return _buildCallInterface();
    }

    return Column(
      children: [
        // Top Bar
        _buildTopBar(),

        // Tab Content
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildFavoritesTab(),
              _buildRecentsTab(),
              _buildContactsTab(),
              _buildKeypadTab(),
              _buildVoicemailTab(),
            ],
          ),
        ),

        // Bottom Tab Bar
        _buildBottomTabBar(),
      ],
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
            const Text(
              'Phone',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.person_add, color: Colors.blue),
              onPressed: _showAddContact,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFavoritesTab() {
    return Column(
      children: [
        // My Number Card
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue[50]!, Colors.blue[100]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.blue[200]!),
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Center(
                  child: Text('👨‍💻', style: TextStyle(fontSize: 28)),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Jay Jawalkar',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _myNumber,
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'My Number',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => _copyToClipboard(_myNumber),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.copy, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
        ),

        // Favorites List
        Expanded(
          child: ListView.builder(
            itemCount: _favorites.length,
            itemBuilder: (context, index) {
              final contact = _favorites[index];
              return _buildContactTile(contact, showFavoriteIcon: true);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRecentsTab() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _recentCalls.length,
      itemBuilder: (context, index) {
        final call = _recentCalls[index];
        return _buildRecentCallTile(call);
      },
    );
  }

  Widget _buildContactsTab() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _allContacts.length,
      itemBuilder: (context, index) {
        final contact = _allContacts[index];
        return _buildContactTile(contact);
      },
    );
  }

  Widget _buildKeypadTab() {
    return Column(
      children: [
        // Display
        Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Container(
                height: 60,
                alignment: Alignment.center,
                child: Text(
                  _dialedNumber.isEmpty ? 'Enter number' : _dialedNumber,
                  style: TextStyle(
                    fontSize: _dialedNumber.length > 15 ? 24 : 32,
                    fontWeight: FontWeight.w300,
                    color: _dialedNumber.isEmpty ? Colors.grey : Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              if (_dialedNumber.isNotEmpty) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: _deleteLastDigit,
                      icon: const Icon(Icons.backspace, color: Colors.grey),
                    ),
                    const SizedBox(width: 20),
                    IconButton(
                      onPressed: () => _copyToClipboard(_dialedNumber),
                      icon: const Icon(Icons.copy, color: Colors.blue),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),

        // Keypad
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                _buildKeypadRow(['1', '2', '3']),
                _buildKeypadRow(['4', '5', '6']),
                _buildKeypadRow(['7', '8', '9']),
                _buildKeypadRow(['*', '0', '#']),
              ],
            ),
          ),
        ),

        // Call Button
        Container(
          padding: const EdgeInsets.all(40),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Call Button
              GestureDetector(
                onTap: _dialedNumber.isNotEmpty ? _makeCall : null,
                child: AnimatedBuilder(
                  animation: _scaleAnimation,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _scaleAnimation.value,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color:
                              _dialedNumber.isNotEmpty
                                  ? Colors.green
                                  : Colors.grey[300],
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.call,
                          color: Colors.white,
                          size: 36,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVoicemailTab() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.voicemail, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'No Voicemails',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Voicemails will appear here',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildKeypadRow(List<String> numbers) {
    return Expanded(
      child: Row(
        children:
            numbers.map((number) {
              return Expanded(
                child: GestureDetector(
                  onTap: () => _addDigit(number),
                  onTapDown: (_) => _dialAnimationController.forward(),
                  onTapUp: (_) => _dialAnimationController.reverse(),
                  onTapCancel: () => _dialAnimationController.reverse(),
                  child: Container(
                    margin: const EdgeInsets.all(4),
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            number,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w300,
                              height: 1.0,
                            ),
                          ),
                          if (number != '*' && number != '#')
                            Text(
                              _getKeypadLetters(number),
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                                height: 1.0,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
      ),
    );
  }

  Widget _buildContactTile(Contact contact, {bool showFavoriteIcon = false}) {
    return ListTile(
      leading: CircleAvatar(
        radius: 25,
        backgroundColor: contact.isMyNumber ? Colors.blue : Colors.grey[300],
        child: Text(contact.avatar, style: const TextStyle(fontSize: 24)),
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              contact.name,
              style: TextStyle(
                fontSize: 16,
                fontWeight:
                    contact.isMyNumber ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
          if (showFavoriteIcon)
            const Icon(Icons.star, color: Colors.orange, size: 20),
        ],
      ),
      subtitle: Text(
        contact.number,
        style: TextStyle(color: Colors.grey[600], fontSize: 14),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.call, color: Colors.blue),
            onPressed: () => _callContact(contact),
          ),
          IconButton(
            icon: const Icon(Icons.message, color: Colors.blue),
            onPressed: () => _sendMessage(contact.number),
          ),
        ],
      ),
      onTap: () => _showContactDetails(contact),
    );
  }

  Widget _buildRecentCallTile(Contact call) {
    IconData callIcon;
    Color iconColor;

    switch (call.callType) {
      case CallType.outgoing:
        callIcon = Icons.call_made;
        iconColor = Colors.blue;
        break;
      case CallType.incoming:
        callIcon = Icons.call_received;
        iconColor = Colors.green;
        break;
      case CallType.missed:
        callIcon = Icons.call_received;
        iconColor = Colors.red;
        break;
    }

    return ListTile(
      leading: CircleAvatar(
        radius: 25,
        backgroundColor: call.isMyNumber ? Colors.blue : Colors.grey[300],
        child: Text(call.avatar, style: const TextStyle(fontSize: 24)),
      ),
      title: Text(
        call.name,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: call.callType == CallType.missed ? Colors.red : Colors.black,
        ),
      ),
      subtitle: Row(
        children: [
          Icon(callIcon, size: 16, color: iconColor),
          const SizedBox(width: 4),
          Text(
            call.time,
            style: TextStyle(color: Colors.grey[600], fontSize: 14),
          ),
        ],
      ),
      trailing: IconButton(
        icon: const Icon(Icons.call, color: Colors.blue),
        onPressed: () => _callContact(call),
      ),
      onTap: () => _showCallDetails(call),
    );
  }

  Widget _buildCallInterface() {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 60),

          // Contact Info
          Text('Calling...', style: TextStyle(fontSize: 18)),
          const SizedBox(height: 20),

          // Contact Avatar
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(width: 4),
            ),
            child: const Center(
              child: Text('📞', style: TextStyle(fontSize: 80)),
            ),
          ),

          const SizedBox(height: 30),

          Text(
            _dialedNumber,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 32,
              fontWeight: FontWeight.w300,
            ),
          ),

          const SizedBox(height: 20),

          if (_callStartTime != null)
            Text(_getCallDuration(), style: TextStyle(fontSize: 16)),

          const Spacer(),

          // Call Controls
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildCallButton(
                Icons.mic_off,
                Colors.grey[700]!,
                () => _toggleMute(),
              ),
              _buildCallButton(
                Icons.dialpad,
                Colors.grey[700]!,
                () => _showCallKeypad(),
              ),
              _buildCallButton(
                Icons.volume_up,
                Colors.grey[700]!,
                () => _toggleSpeaker(),
              ),
            ],
          ),

          const SizedBox(height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildCallButton(
                Icons.person_add,
                Colors.grey[700]!,
                () => _addCallParticipant(),
              ),
              _buildCallButton(
                Icons.videocam,
                Colors.grey[700]!,
                () => _toggleVideo(),
              ),
              _buildCallButton(
                Icons.contacts,
                Colors.grey[700]!,
                () => _showContacts(),
              ),
            ],
          ),

          const SizedBox(height: 40),

          // End Call Button
          GestureDetector(
            onTap: _endCall,
            child: Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.call_end, color: Colors.white, size: 36),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildCallButton(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _buildBottomTabBar() {
    return Container(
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
        child: TabBar(
          controller: _tabController,
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(icon: Icon(Icons.star), text: 'Favorites'),
            Tab(icon: Icon(Icons.schedule), text: 'Recents'),
            Tab(icon: Icon(Icons.contacts), text: 'Contacts'),
            Tab(icon: Icon(Icons.dialpad), text: 'Keypad'),
            Tab(icon: Icon(Icons.voicemail), text: 'Voicemail'),
          ],
        ),
      ),
    );
  }

  // Helper Methods
  String _getKeypadLetters(String number) {
    switch (number) {
      case '2':
        return 'ABC';
      case '3':
        return 'DEF';
      case '4':
        return 'GHI';
      case '5':
        return 'JKL';
      case '6':
        return 'MNO';
      case '7':
        return 'PQRS';
      case '8':
        return 'TUV';
      case '9':
        return 'WXYZ';
      default:
        return '';
    }
  }

  void _addDigit(String digit) {
    setState(() {
      _dialedNumber += digit;
    });
    HapticFeedback.lightImpact();
  }

  void _deleteLastDigit() {
    if (_dialedNumber.isNotEmpty) {
      setState(() {
        _dialedNumber = _dialedNumber.substring(0, _dialedNumber.length - 1);
      });
      HapticFeedback.lightImpact();
    }
  }

  void _makeCall() {
    if (_dialedNumber.isNotEmpty) {
      setState(() {
        _isCallActive = true;
        _callStartTime = DateTime.now();
      });
      HapticFeedback.mediumImpact();

      // Simulate call ending after 10 seconds
      Future.delayed(const Duration(seconds: 10), () {
        if (_isCallActive) {
          _endCall();
        }
      });
    }
  }

  void _callContact(Contact contact) {
    setState(() {
      _dialedNumber = contact.number;
      _isCallActive = true;
      _callStartTime = DateTime.now();
    });
    HapticFeedback.mediumImpact();

    // Simulate call ending after 10 seconds
    Future.delayed(const Duration(seconds: 10), () {
      if (_isCallActive) {
        _endCall();
      }
    });
  }

  void _endCall() {
    setState(() {
      _isCallActive = false;
      _callStartTime = null;
    });
    HapticFeedback.mediumImpact();
    _showStatusMessage('Call ended');
  }

  String _getCallDuration() {
    if (_callStartTime == null) return '';
    final duration = DateTime.now().difference(_callStartTime!);
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    _showStatusMessage('Copied to clipboard');
  }

  void _sendMessage(String number) {
    _showStatusMessage('Opening Messages for $number');
  }

  void _showAddContact() {
    _showStatusMessage('Add Contact feature');
  }

  void _showContactDetails(Contact contact) {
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
                      CircleAvatar(
                        radius: 40,
                        backgroundColor:
                            contact.isMyNumber ? Colors.blue : Colors.grey[300],
                        child: Text(
                          contact.avatar,
                          style: const TextStyle(fontSize: 48),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        contact.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        contact.number,
                        style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                      ),
                      if (contact.isMyNumber) ...[
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'My Number',
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildContactAction('Call', Icons.call, Colors.blue),
                          _buildContactAction(
                            'Message',
                            Icons.message,
                            Colors.green,
                          ),
                          _buildContactAction(
                            'Copy',
                            Icons.copy,
                            Colors.orange,
                          ),
                          _buildContactAction(
                            'Share',
                            Icons.share,
                            Colors.purple,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
    );
  }

  Widget _buildContactAction(String label, IconData icon, Color color) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        _showStatusMessage('$label selected');
      },
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  void _showCallDetails(Contact call) {
    _showStatusMessage('Call details for ${call.name}');
  }

  // Call interface methods
  void _toggleMute() => _showStatusMessage('Mute toggled');
  void _showCallKeypad() => _showStatusMessage('Call keypad');
  void _toggleSpeaker() => _showStatusMessage('Speaker toggled');
  void _addCallParticipant() => _showStatusMessage('Add participant');
  void _toggleVideo() => _showStatusMessage('Video call');
  void _showContacts() => _showStatusMessage('Contacts');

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
class Contact {
  final String name;
  final String number;
  final String avatar;
  final CallType callType;
  final String time;
  final bool isMyNumber;

  Contact({
    required this.name,
    required this.number,
    required this.avatar,
    this.callType = CallType.outgoing,
    this.time = '',
    this.isMyNumber = false,
  });
}

enum CallType { incoming, outgoing, missed }
