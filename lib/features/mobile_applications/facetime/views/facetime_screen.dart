import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jay_jawalkar/constants/base_app.dart';
import 'package:url_launcher/url_launcher.dart';

class FacetimeScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;

  const FacetimeScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<FacetimeScreen> createState() => _FacetimeScreenState();
}

class _FacetimeScreenState extends State<FacetimeScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _pulseController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _pulseAnimation;

  bool _isInCall = false;
  bool _isVideoEnabled = true;
  bool _isMuted = false;
  bool _isSpeakerOn = false;
  bool _showScheduleMeeting = false;

  // Meeting scheduling controllers
  final TextEditingController _meetingTitleController = TextEditingController();
  final TextEditingController _meetingDescriptionController =
      TextEditingController();
  final TextEditingController _participantEmailController =
      TextEditingController();

  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  Duration _meetingDuration = const Duration(hours: 1);

  // Your contact info
  final Contact _jayContact = Contact(
    name: 'Jay Jawalkar',
    title: 'Flutter Developer',
    email: 'jay.jawalkar@gmail.com',
    phone: '+91 9730516224',
    avatar: '👨‍💻',
    isOnline: true,
  );

  // Sample recent calls and contacts
  final List<CallHistory> _recentCalls = [
    CallHistory(
      contact: Contact(
        name: 'Jay Jawalkar',
        title: 'Flutter Developer',
        email: 'jay.jawalkar@gmail.com',
        phone: '+91 9730516224',
        avatar: '👨‍💻',
        isOnline: true,
      ),
      callType: CallType.outgoing,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      duration: const Duration(minutes: 15),
    ),
  ];

  final List<ScheduledMeeting> _scheduledMeetings = [
    ScheduledMeeting(
      id: '1',
      title: 'Flutter Development Consultation',
      description: 'Discuss project requirements and timeline',
      organizer: 'Jay Jawalkar',
      participantEmail: 'client@example.com',
      scheduledTime: DateTime.now().add(const Duration(days: 1)),
      duration: const Duration(hours: 1),
      status: MeetingStatus.scheduled,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _animationController.forward();
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pulseController.dispose();
    _meetingTitleController.dispose();
    _meetingDescriptionController.dispose();
    _participantEmailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseAppScreen(
      backButtonColor: Colors.white,
      color: Colors.black,
      frameHeight: widget.frameHeight,
      frameWidth: widget.frameWidth,
      frameAspectRatio: widget.frameAspectRatio,
      title: '',
      onBack: widget.onBack,
      child: _buildFacetimeContent(),
    );
  }

  Widget _buildFacetimeContent() {
    if (_isInCall) {
      return _buildVideoCallInterface();
    } else if (_showScheduleMeeting) {
      return _buildScheduleMeetingInterface();
    } else {
      return _buildMainInterface();
    }
  }

  Widget _buildMainInterface() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black, Colors.grey[900]!],
        ),
      ),
      child: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildJayContactCard(),
                      const SizedBox(height: 30),
                      _buildQuickActions(),
                      const SizedBox(height: 30),

                      _buildRecentCalls(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green[400]!, Colors.green[600]!],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(Icons.videocam, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'FaceTime',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Video Calls & Meetings',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJayContactCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.green[400]!.withOpacity(0.8),
            Colors.green[600]!.withOpacity(0.9),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Stack(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        _jayContact.avatar,
                        style: const TextStyle(fontSize: 40),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 5,
                    right: 5,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.green[300],
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _jayContact.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _jayContact.title,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Available for meetings',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const SizedBox(width: 8),
              Expanded(
                child: _buildCallButton(
                  'Schedule Meeting',
                  Colors.green[600]!,
                  Colors.white,
                  _showScheduleMeetingDialog,
                ),
              ),
              const SizedBox(width: 8),
              // New Email Jay button
              GestureDetector(
                onTap: () => _quickEmailJay(),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.email, color: Colors.white, size: 24),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildQuickActionCard(
                  'Schedule\nMeeting',
                  Icons.calendar_today,
                  Colors.blue,
                  () => _showScheduleMeetingDialog(),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildQuickActionCard(
                  'Join\nMeeting',
                  Icons.meeting_room,
                  Colors.orange,
                  _joinMeeting,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildQuickActionCard(
                  'Share\nContact',
                  Icons.share,
                  Colors.purple,
                  _shareContact,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionCard(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: () {
        onTap();
        HapticFeedback.lightImpact();
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey[800]!),
        ),
        child: Column(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentCalls() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          ..._recentCalls.map((call) => _buildRecentCallTile(call)).toList(),
        ],
      ),
    );
  }

  Widget _buildRecentCallTile(CallHistory call) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[800]!),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey[800],
            child: Text(
              call.contact.avatar,
              style: const TextStyle(fontSize: 24),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  call.contact.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      call.callType == CallType.outgoing
                          ? Icons.call_made
                          : Icons.call_received,
                      color: Colors.green,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _formatCallTime(call.timestamp),
                      style: TextStyle(color: Colors.grey[400], fontSize: 14),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _startVideoCall(call.contact),
            icon: const Icon(Icons.videocam, color: Colors.green),
          ),
        ],
      ),
    );
  }

  Widget _buildCallButton(
    String label,
    Color textColor,
    Color backgroundColor,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: () {
        onTap();
        HapticFeedback.mediumImpact();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: textColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoCallInterface() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1a1a1a), Color(0xFF2d2d2d)],
        ),
      ),
      child: SafeArea(
        child: Stack(
          children: [
            // Main video area
            Center(
              child: Container(
                width: double.infinity,
                height: 400,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _pulseAnimation,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: _pulseAnimation.value,
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.green, width: 4),
                            ),
                            child: Center(
                              child: Text(
                                _jayContact.avatar,
                                style: const TextStyle(fontSize: 80),
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 20),
                    Text(
                      _jayContact.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Connecting...',
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),

            // Picture-in-picture (self view)
            Positioned(
              top: 20,
              right: 20,
              child: Container(
                width: 120,
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Center(
                  child: Text('📱', style: TextStyle(fontSize: 40)),
                ),
              ),
            ),

            // Call controls
            Positioned(
              bottom: 50,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildCallControlButton(
                    _isMuted ? Icons.mic_off : Icons.mic,
                    _isMuted ? Colors.red : Colors.white,
                    _toggleMute,
                  ),
                  _buildCallControlButton(
                    _isVideoEnabled ? Icons.videocam : Icons.videocam_off,
                    _isVideoEnabled ? Colors.white : Colors.red,
                    _toggleVideo,
                  ),
                  _buildCallControlButton(
                    _isSpeakerOn ? Icons.volume_up : Icons.hearing,
                    _isSpeakerOn ? Colors.blue : Colors.white,
                    _toggleSpeaker,
                  ),
                  _buildCallControlButton(Icons.call_end, Colors.red, _endCall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCallControlButton(
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: () {
        onTap();
        HapticFeedback.lightImpact();
      },
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey[700]!),
        ),
        child: Icon(icon, color: color, size: 28),
      ),
    );
  }

  Widget _buildScheduleMeetingInterface() {
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            _buildScheduleHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: _buildScheduleForm(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              setState(() {
                _showScheduleMeeting = false;
              });
            },
            icon: const Icon(Icons.arrow_back, color: Colors.black),
          ),
          const SizedBox(width: 16),
          const Text(
            'Schedule Meeting',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFormField(
          'Meeting Title',
          _meetingTitleController,
          'Enter meeting title',
          Icons.title,
        ),
        const SizedBox(height: 20),
        _buildFormField(
          'Description',
          _meetingDescriptionController,
          'Meeting description (optional)',
          Icons.description,
          maxLines: 3,
        ),
        const SizedBox(height: 20),
        _buildFormField(
          'Participant Email',
          _participantEmailController,
          'Enter participant email',
          Icons.email,
        ),
        const SizedBox(height: 30),
        _buildDateTimeSelector(),
        const SizedBox(height: 30),
        _buildDurationSelector(),
        const SizedBox(height: 40),
        _buildScheduleButtons(),
      ],
    );
  }

  Widget _buildFormField(
    String label,
    TextEditingController controller,
    String hint,
    IconData icon, {
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: Colors.grey),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.green),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateTimeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Date & Time',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: _selectDate,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Text(
                        _formatDate(_selectedDate),
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GestureDetector(
                onTap: _selectTime,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.access_time, color: Colors.grey),
                      const SizedBox(width: 12),
                      Text(
                        _selectedTime.format(context),
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDurationSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Duration',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildDurationChip('30 min', const Duration(minutes: 30)),
            const SizedBox(width: 12),
            _buildDurationChip('1 hour', const Duration(hours: 1)),
            const SizedBox(width: 12),
            _buildDurationChip('2 hours', const Duration(hours: 2)),
          ],
        ),
      ],
    );
  }

  Widget _buildDurationChip(String label, Duration duration) {
    final isSelected = _meetingDuration == duration;
    return GestureDetector(
      onTap: () {
        setState(() {
          _meetingDuration = duration;
        });
        HapticFeedback.lightImpact();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey[300]!,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildScheduleButtons() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: _scheduleMeeting,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Schedule Meeting',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton(
            onPressed: () {
              setState(() {
                _showScheduleMeeting = false;
              });
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.grey),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Cancel',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Methods
  void _startVideoCall(Contact contact) {
    setState(() {
      _isInCall = true;
    });
    HapticFeedback.mediumImpact();

    // Simulate call ending after 10 seconds
    Future.delayed(const Duration(seconds: 10), () {
      if (_isInCall) {
        _endCall();
      }
    });
  }

  void _endCall() {
    setState(() {
      _isInCall = false;
    });
    HapticFeedback.mediumImpact();
    _showStatusMessage('Call ended');
  }

  void _toggleMute() {
    setState(() {
      _isMuted = !_isMuted;
    });
    _showStatusMessage(_isMuted ? 'Muted' : 'Unmuted');
  }

  void _toggleVideo() {
    setState(() {
      _isVideoEnabled = !_isVideoEnabled;
    });
    _showStatusMessage(_isVideoEnabled ? 'Video on' : 'Video off');
  }

  void _toggleSpeaker() {
    setState(() {
      _isSpeakerOn = !_isSpeakerOn;
    });
    _showStatusMessage(_isSpeakerOn ? 'Speaker on' : 'Speaker off');
  }

  void _showScheduleMeetingDialog() {
    setState(() {
      _showScheduleMeeting = true;
      _meetingTitleController.text = 'Meeting with Jay Jawalkar';
      _meetingDescriptionController.text =
          'Discuss Flutter development project';
      _participantEmailController.clear();
    });
  }

  void _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _scheduleMeeting() async {
    if (_meetingTitleController.text.isEmpty) {
      _showStatusMessage('Please enter meeting title');
      return;
    }

    if (_participantEmailController.text.isEmpty) {
      _showStatusMessage('Please enter participant email');
      return;
    }

    final scheduledTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    final newMeeting = ScheduledMeeting(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _meetingTitleController.text,
      description: _meetingDescriptionController.text,
      organizer: _jayContact.name,
      participantEmail: _participantEmailController.text,
      scheduledTime: scheduledTime,
      duration: _meetingDuration,
      status: MeetingStatus.scheduled,
    );

    setState(() {
      _scheduledMeetings.insert(0, newMeeting);
      _showScheduleMeeting = false;
    });

    // Send real email to Jay
    await _sendMeetingEmailToJay(newMeeting);

    _showStatusMessage('Meeting scheduled successfully!');
    _addToCalendar(newMeeting);
    HapticFeedback.mediumImpact();
  }

  // Add this new method to send real email to Jay:
  Future<void> _sendMeetingEmailToJay(ScheduledMeeting meeting) async {
    final String jayEmail = 'jawalkarjay7@gmail.com';
    final String subject = Uri.encodeComponent(
      'New FaceTime Meeting Scheduled: ${meeting.title}',
    );

    final String body = Uri.encodeComponent('''Hi Jay,

A new FaceTime meeting has been scheduled through your portfolio app!

📅 Meeting Details:
━━━━━━━━━━━━━━━━━━━━
📋 Title: ${meeting.title}
📝 Description: ${meeting.description.isNotEmpty ? meeting.description : 'No description provided'}
👤 Participant: ${meeting.participantEmail}
📅 Date & Time: ${_formatMeetingDateTime(meeting.scheduledTime)}
⏱️ Duration: ${meeting.duration.inMinutes} minutes
🆔 Meeting ID: ${meeting.id}

📞 Contact Information:
━━━━━━━━━━━━━━━━━━━━
📧 Participant Email: ${meeting.participantEmail}

💡 Next Steps:
━━━━━━━━━━━━━━━━━━━━
1. Review the meeting details
2. Add to your calendar
3. Send meeting confirmation to participant
4. Prepare meeting agenda if needed

🔗 Meeting was scheduled via your portfolio app's FaceTime feature.

Best regards,
Your Portfolio App
      ''');

    // Try multiple email methods
    await _tryMultipleEmailMethods(jayEmail, subject, body);
  }

  // Method to try different email approaches
  Future<void> _tryMultipleEmailMethods(
    String email,
    String subject,
    String body,
  ) async {
    // Method 1: Try Gmail app
    final Uri gmailUri = Uri.parse(
      'googlegmail://co?to=$email&subject=$subject&body=$body',
    );

    // Method 2: Try default mail app
    final Uri mailtoUri = Uri.parse(
      'mailto:$email?subject=$subject&body=$body',
    );

    // Method 3: Try web Gmail
    final Uri webGmailUri = Uri.parse(
      'https://mail.google.com/mail/?view=cm&fs=1&to=$email&subject=$subject&body=$body',
    );

    try {
      // Try Gmail app first
      if (await canLaunchUrl(gmailUri)) {
        await launchUrl(gmailUri);
        _showStatusMessage('Gmail opened - Email ready to send!');
      }
      // Try default mail app
      else if (await canLaunchUrl(mailtoUri)) {
        await launchUrl(mailtoUri, mode: LaunchMode.externalApplication);
        _showStatusMessage('Mail app opened - Email ready to send!');
      }
      // Try web Gmail as fallback
      else if (await canLaunchUrl(webGmailUri)) {
        await launchUrl(webGmailUri, mode: LaunchMode.externalApplication);
        _showStatusMessage('Web Gmail opened - Email ready to send!');
      } else {
        // Show email details for manual sending
        _showManualEmailDialog(email, subject, body);
      }
    } catch (e) {
      // Fallback: Show email details
      _showManualEmailDialog(email, subject, body);
    }
  }

  // Method to show manual email dialog if automatic email fails
  void _showManualEmailDialog(String email, String subject, String body) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Email Jay Manually'),
            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Please send this email manually:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  SelectableText('To: $email'),
                  const SizedBox(height: 8),
                  SelectableText('Subject: ${Uri.decodeComponent(subject)}'),
                  const SizedBox(height: 8),
                  SelectableText('Body:\n${Uri.decodeComponent(body)}'),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  // Copy email to clipboard
                  Clipboard.setData(
                    ClipboardData(
                      text:
                          'To: $email\nSubject: ${Uri.decodeComponent(subject)}\n\n${Uri.decodeComponent(body)}',
                    ),
                  );
                  Navigator.pop(context);
                  _showStatusMessage('Email details copied to clipboard!');
                },
                child: const Text('Copy to Clipboard'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  // Add this helper method to format meeting date and time:
  String _formatMeetingDateTime(DateTime dateTime) {
    final days = [
      'Sunday',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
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

    final dayName = days[dateTime.weekday % 7];
    final monthName = months[dateTime.month - 1];
    final day = dateTime.day;
    final year = dateTime.year;
    final hour = dateTime.hour;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);

    return '$dayName, $monthName $day, $year at $displayHour:$minute $period';
  }

  // Update the existing _addToCalendar method to also send email:
  void _addToCalendar(ScheduledMeeting meeting) {
    // Simulate adding to calendar
    _showStatusMessage('Meeting added to calendar & email sent to Jay!');
  }

  void _joinMeeting() {
    _showStatusMessage('Joining meeting...');
  }

  void _shareContact() {
    _showStatusMessage('Sharing Jay\'s contact information');
  }

  String _formatCallTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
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

  // Add the quick email method that was referenced but missing:
  Future<void> _quickEmailJay() async {
    final String jayEmail = 'jawalkarjay7@gmail.com';
    final String subject = Uri.encodeComponent(
      'Quick Message from Portfolio App',
    );
    final String body = Uri.encodeComponent('''Hi Jay,

I'm reaching out through your portfolio app's FaceTime feature!

[Your message here]

Best regards
      ''');

    await _tryMultipleEmailMethods(jayEmail, subject, body);
  }
}

// Data Models
class Contact {
  final String name;
  final String title;
  final String email;
  final String phone;
  final String avatar;
  final bool isOnline;

  Contact({
    required this.name,
    required this.title,
    required this.email,
    required this.phone,
    required this.avatar,
    this.isOnline = false,
  });
}

class CallHistory {
  final Contact contact;
  final CallType callType;
  final DateTime timestamp;
  final Duration duration;

  CallHistory({
    required this.contact,
    required this.callType,
    required this.timestamp,
    required this.duration,
  });
}

class ScheduledMeeting {
  final String id;
  final String title;
  final String description;
  final String organizer;
  final String participantEmail;
  final DateTime scheduledTime;
  final Duration duration;
  final MeetingStatus status;

  ScheduledMeeting({
    required this.id,
    required this.title,
    required this.description,
    required this.organizer,
    required this.participantEmail, // This was incomplete
    required this.scheduledTime,
    required this.duration,
    required this.status,
  });
}

// Enums
enum CallType { incoming, outgoing }

enum MeetingStatus { scheduled, ongoing, completed, cancelled }
