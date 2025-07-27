import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jay_jawalkar/constants/base_app.dart';

class MessageScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;

  const MessageScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _typingAnimationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _typingAnimation;

  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _messageFocusNode = FocusNode();

  bool _isComposingMessage = false;
  bool _showTypingIndicator = false;

  // Your contact info
  final Contact _jayContact = Contact(
    name: 'Jay Jawalkar',
    phoneNumber: '+91 9730516224',
    avatar: '👨‍💻',
    isOnline: true,
    lastSeen: 'online now',
  );

  // Sample conversations
  final List<Conversation> _conversations = [
    Conversation(
      id: '1',
      contact: Contact(
        name: 'Jay Jawalkar',
        phoneNumber: '+91 9730516224',
        avatar: '👨‍💻',
        isOnline: true,
        lastSeen: 'online now',
      ),
      lastMessage: 'Thanks for checking out my portfolio app! 🚀',
      timestamp: '2:30 PM',
      unreadCount: 0,
      messages: [
        Message(
          id: '1',
          text: 'Hey! Welcome to my portfolio app! 👋',
          isFromMe: false,
          timestamp: DateTime.now().subtract(const Duration(hours: 2)),
          status: MessageStatus.delivered,
        ),
        Message(
          id: '2',
          text: 'Feel free to send me a message anytime!',
          isFromMe: false,
          timestamp: DateTime.now().subtract(
            const Duration(hours: 2, minutes: 1),
          ),
          status: MessageStatus.delivered,
        ),
        Message(
          id: '3',
          text: 'Thanks for checking out my portfolio app! 🚀',
          isFromMe: false,
          timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
          status: MessageStatus.delivered,
        ),
      ],
    ),
  ];

  Conversation? _selectedConversation;
  bool _isInChatView = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _typingAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _typingAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _typingAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    _animationController.forward();

    _messageController.addListener(() {
      setState(() {
        _isComposingMessage = _messageController.text.isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _typingAnimationController.dispose();
    _messageController.dispose();
    _scrollController.dispose();
    _messageFocusNode.dispose();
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
      child: _buildMessageContent(),
    );
  }

  Widget _buildMessageContent() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        color: Colors.white,
        child:
            _isInChatView && _selectedConversation != null
                ? _buildChatView(_selectedConversation!)
                : _buildConversationsList(),
      ),
    );
  }

  Widget _buildConversationsList() {
    return Column(
      children: [
        _buildTopBar(),
        _buildQuickMessageToJay(),
        Expanded(child: _buildActualConversationsList()), // Fixed!
      ],
    );
  }

  Widget _buildActualConversationsList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _conversations.length,
      itemBuilder: (context, index) {
        final conversation = _conversations[index];
        return _buildConversationTile(conversation);
      },
    );
  }

  Widget _buildConversationTile(Conversation conversation) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.grey[300],
            child: Text(
              conversation.contact.avatar,
              style: const TextStyle(fontSize: 24),
            ),
          ),
          if (conversation.contact.isOnline)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
        ],
      ),
      title: Text(
        conversation.contact.name,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        conversation.lastMessage,
        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            conversation.timestamp,
            style: TextStyle(fontSize: 12, color: Colors.grey[500]),
          ),
          if (conversation.unreadCount > 0)
            Container(
              margin: const EdgeInsets.only(top: 4),
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
              child: Text(
                conversation.unreadCount.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
      onTap: () => _openConversation(conversation),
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
              'Messages',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.edit_square, color: Colors.blue),
              onPressed: _showNewMessageOptions,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickMessageToJay() {
    return Container(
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
                  'Message Jay Jawalkar',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _jayContact.phoneNumber,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Send me a message!',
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
            onTap: () => _openChatWithJay(),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.message, color: Colors.white, size: 24),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatView(Conversation conversation) {
    return Column(
      children: [
        _buildChatHeader(conversation),
        Expanded(child: _buildMessagesList(conversation)),
        if (_showTypingIndicator) _buildTypingIndicator(),
        _buildMessageInput(),
      ],
    );
  }

  Widget _buildChatHeader(Conversation conversation) {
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
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.blue),
              onPressed: () {
                setState(() {
                  _isInChatView = false;
                  _selectedConversation = null;
                });
              },
            ),
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.grey[300],
              child: Text(
                conversation.contact.avatar,
                style: const TextStyle(fontSize: 20),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    conversation.contact.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    conversation.contact.lastSeen,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.call, color: Colors.blue),
              onPressed: () => _makeCall(conversation.contact),
            ),
            IconButton(
              icon: const Icon(Icons.videocam, color: Colors.blue),
              onPressed: () => _makeVideoCall(conversation.contact),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessagesList(Conversation conversation) {
    return Container(
      color: Colors.grey[50],
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemCount: conversation.messages.length,
        itemBuilder: (context, index) {
          final message = conversation.messages[index];
          return _buildMessageBubble(message);
        },
      ),
    );
  }

  Widget _buildMessageBubble(Message message) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment:
            message.isFromMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!message.isFromMe) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey[300],
              child: Text(
                _jayContact.avatar,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: message.isFromMe ? Colors.blue : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: TextStyle(
                      color: message.isFromMe ? Colors.white : Colors.black,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formatTime(message.timestamp),
                        style: TextStyle(
                          color:
                              message.isFromMe
                                  ? Colors.white.withOpacity(0.7)
                                  : Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                      if (message.isFromMe) ...[
                        const SizedBox(width: 4),
                        Icon(
                          message.status == MessageStatus.sent
                              ? Icons.done
                              : message.status == MessageStatus.delivered
                              ? Icons.done_all
                              : Icons.done_all,
                          size: 16,
                          color:
                              message.status == MessageStatus.read
                                  ? Colors.blue[200]
                                  : Colors.white.withOpacity(0.7),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (message.isFromMe) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.blue[100],
              child: const Text('👤', style: TextStyle(fontSize: 16)),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return AnimatedBuilder(
      animation: _typingAnimation,
      builder: (context, child) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: Colors.grey[300],
                child: Text(
                  _jayContact.avatar,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildTypingDot(0),
                    const SizedBox(width: 4),
                    _buildTypingDot(1),
                    const SizedBox(width: 4),
                    _buildTypingDot(2),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTypingDot(int index) {
    return AnimatedBuilder(
      animation: _typingAnimation,
      builder: (context, child) {
        final delay = index * 0.2;
        final value = (_typingAnimation.value - delay).clamp(0.0, 1.0);
        final opacity = (value * 2).clamp(0.0, 1.0);

        return Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(opacity),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(16),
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
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        focusNode: _messageFocusNode,
                        decoration: const InputDecoration(
                          hintText: 'iMessage',
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                        maxLines: null,
                        textCapitalization: TextCapitalization.sentences,
                      ),
                    ),
                    if (!_isComposingMessage) ...[
                      IconButton(
                        icon: const Icon(Icons.camera_alt, color: Colors.grey),
                        onPressed: _attachPhoto,
                      ),
                      IconButton(
                        icon: const Icon(Icons.mic, color: Colors.grey),
                        onPressed: _startVoiceMessage,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: _isComposingMessage ? _sendMessage : null,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: _isComposingMessage ? Colors.blue : Colors.grey[300],
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_upward,
                  color: _isComposingMessage ? Colors.white : Colors.grey,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Methods
  void _openChatWithJay() {
    setState(() {
      _selectedConversation = _conversations.first;
      _isInChatView = true;
    });
    HapticFeedback.lightImpact();
  }

  void _openConversation(Conversation conversation) {
    setState(() {
      _selectedConversation = conversation;
      _isInChatView = true;
      conversation.unreadCount = 0;
    });
    HapticFeedback.lightImpact();
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    final newMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: _messageController.text.trim(),
      isFromMe: true,
      timestamp: DateTime.now(),
      status: MessageStatus.sent,
    );

    setState(() {
      _selectedConversation!.messages.add(newMessage);
      _selectedConversation!.lastMessage = newMessage.text;
      _selectedConversation!.timestamp = 'now';
      _messageController.clear();
      _isComposingMessage = false;
    });

    _scrollToBottom();
    _simulateResponse();
    HapticFeedback.lightImpact();
  }

  void _simulateResponse() {
    setState(() {
      _showTypingIndicator = true;
    });
    _typingAnimationController.repeat();

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        final responses = [
          'Thanks for your message! 😊',
          'I appreciate you reaching out!',
          'Great to hear from you! 👍',
          'Thanks for trying out my portfolio app!',
          'Feel free to connect with me anytime!',
        ];

        final responseMessage = Message(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          text: responses[DateTime.now().millisecond % responses.length],
          isFromMe: false,
          timestamp: DateTime.now(),
          status: MessageStatus.delivered,
        );

        setState(() {
          _showTypingIndicator = false;
          _selectedConversation!.messages.add(responseMessage);
          _selectedConversation!.lastMessage = responseMessage.text;
          _selectedConversation!.timestamp = 'now';
        });

        _typingAnimationController.stop();
        _scrollToBottom();
      }
    });
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'now';
    }
  }

  void _showNewMessageOptions() {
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
                      const Text(
                        'New Message',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.blue,
                          child: Text(_jayContact.avatar),
                        ),
                        title: Text(_jayContact.name),
                        subtitle: Text(_jayContact.phoneNumber),
                        trailing: const Icon(Icons.message, color: Colors.blue),
                        onTap: () {
                          Navigator.pop(context);
                          _openChatWithJay();
                        },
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

  void _makeCall(Contact contact) {
    _showStatusMessage('Calling ${contact.name}...');
  }

  void _makeVideoCall(Contact contact) {
    _showStatusMessage('Starting video call with ${contact.name}...');
  }

  void _attachPhoto() {
    _showStatusMessage('Photo attachment feature');
  }

  void _startVoiceMessage() {
    _showStatusMessage('Voice message feature');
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
class Contact {
  final String name;
  final String phoneNumber;
  final String avatar;
  final bool isOnline;
  final String lastSeen;

  Contact({
    required this.name,
    required this.phoneNumber,
    required this.avatar,
    this.isOnline = false,
    this.lastSeen = '',
  });
}

class Conversation {
  final String id;
  final Contact contact;
  String lastMessage;
  String timestamp;
  int unreadCount;
  final List<Message> messages;

  Conversation({
    required this.id,
    required this.contact,
    required this.lastMessage,
    required this.timestamp,
    this.unreadCount = 0,
    required this.messages,
  });
}

class Message {
  final String id;
  final String text;
  final bool isFromMe;
  final DateTime timestamp;
  final MessageStatus status;

  Message({
    required this.id,
    required this.text,
    required this.isFromMe,
    required this.timestamp,
    required this.status,
  });
}

enum MessageStatus { sent, delivered, read }
