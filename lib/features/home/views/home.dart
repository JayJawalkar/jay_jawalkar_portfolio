import 'dart:async';
import 'package:flutter/material.dart';
import 'package:jay_jawalkar/features/mobile/views/mobile_frame.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool _showPhone = false;

  void _showPhoneFrame() {
    setState(() {
      _showPhone = true;
    });
  }

  void _hidePhoneFrame() {
    setState(() {
      _showPhone = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isSmallScreen = constraints.maxWidth < 768;
          final isMobile = constraints.maxWidth < 600;
          final isVerySmallHeight = constraints.maxHeight < 600;

          return Stack(
            children: [
              // Clean dark background
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.grey.shade900, Colors.black],
                  ),
                ),
              ),

              // Main content layout
              if (isMobile)
                // Mobile layout - Phone first, portfolio below
                MobileLayout(
                  showPhone: _showPhone,
                  onShowPhone: _showPhoneFrame,
                  onHidePhone: _hidePhoneFrame,
                  isVerySmallHeight: isVerySmallHeight,
                )
              else
                // Desktop layout - Portfolio, phone, and terminal
                DesktopLayout(
                  isSmallScreen: isSmallScreen,
                  showPhone: _showPhone,
                  onShowPhone: _showPhoneFrame,
                  onHidePhone: _hidePhoneFrame,
                  isVerySmallHeight: isVerySmallHeight,
                ),
            ],
          );
        },
      ),
    );
  }
}

class MobileLayout extends StatelessWidget {
  final bool showPhone;
  final VoidCallback onShowPhone;
  final VoidCallback onHidePhone;
  final bool isVerySmallHeight;

  const MobileLayout({
    super.key,
    required this.showPhone,
    required this.onShowPhone,
    required this.onHidePhone,
    required this.isVerySmallHeight,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    // Adjust heights based on screen size
    final phoneContainerHeight = isVerySmallHeight
        ? screenHeight * 0.75
        : screenHeight * 0.85;

    final phoneFrameWidth = screenWidth * 0.8;
    final phoneFrameHeight = isVerySmallHeight
        ? screenHeight * 0.55
        : screenHeight * 0.7;

    return SafeArea(
      child: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: screenHeight - MediaQuery.of(context).padding.top - MediaQuery.of(context).padding.bottom,
          ),
          child: Column(
            children: [
              // Phone showcase section with responsive height
              Container(
                height: phoneContainerHeight,
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (!showPhone) ...[
                        // Phone frame when off - responsive size
                        Flexible(
                          child: Container(
                            width: phoneFrameWidth,
                            height: phoneFrameHeight,
                            constraints: BoxConstraints(
                              maxWidth: isVerySmallHeight ? 300 : 380,
                              maxHeight: isVerySmallHeight ? 500 : 780,
                              minWidth: 200,
                              minHeight: isVerySmallHeight ? 350 : 500,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade800,
                              borderRadius: BorderRadius.circular(isVerySmallHeight ? 30 : 40),
                              border: Border.all(
                                color: Colors.grey.shade600,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  blurRadius: 15,
                                  spreadRadius: 5,
                                  offset: Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.phone_android,
                                  color: Colors.grey.shade500,
                                  size: isVerySmallHeight ? 60 : 80,
                                ),
                                SizedBox(height: isVerySmallHeight ? 16 : 24),
                                Text(
                                  "Device Off",
                                  style: TextStyle(
                                    color: Colors.grey.shade400,
                                    fontSize: isVerySmallHeight ? 16 : 20,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "Tap to power on",
                                  style: TextStyle(
                                    color: Colors.grey.shade500,
                                    fontSize: isVerySmallHeight ? 12 : 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Spacer with minimum height
                        SizedBox(height: isVerySmallHeight ? 16 : 20),

                        // Power on button - responsive styling
                        Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.shade400.withOpacity(0.3),
                                blurRadius: 15,
                                spreadRadius: 2,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ElevatedButton.icon(
                            onPressed: onShowPhone,
                            icon: Icon(
                              Icons.power_settings_new,
                              size: isVerySmallHeight ? 20 : 24,
                            ),
                            label: Text(
                              "Power On Device",
                              style: TextStyle(
                                fontSize: isVerySmallHeight ? 14 : 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue.shade400,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                horizontal: isVerySmallHeight ? 24 : 40,
                                vertical: isVerySmallHeight ? 12 : 20,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 8,
                            ),
                          ),
                        ),

                        SizedBox(height: isVerySmallHeight ? 16 : 30),
                      ] else ...[
                        // Active phone display - flexible sizing
                        Expanded(
                          child: Container(
                            constraints: BoxConstraints(
                              maxHeight: phoneFrameHeight,
                              maxWidth: isVerySmallHeight ? 320 : 400,
                              minHeight: isVerySmallHeight ? 400 : 500,
                            ),
                            child: MobileFrame(
                              isUnlocked: true,
                              isCompactMode: isVerySmallHeight,
                            ),
                          ),
                        ),

                        SizedBox(height: isVerySmallHeight ? 12 : 24),

                        // Power off button - responsive styling
                        Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.red.shade400.withOpacity(0.2),
                                blurRadius: 10,
                                spreadRadius: 1,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: TextButton.icon(
                            onPressed: onHidePhone,
                            icon: Icon(
                              Icons.power_off,
                              size: isVerySmallHeight ? 16 : 20,
                            ),
                            label: Text(
                              "Power Off",
                              style: TextStyle(
                                fontSize: isVerySmallHeight ? 14 : 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.red.shade400,
                              backgroundColor: Colors.red.shade400.withOpacity(0.1),
                              padding: EdgeInsets.symmetric(
                                horizontal: isVerySmallHeight ? 20 : 28,
                                vertical: isVerySmallHeight ? 10 : 14,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: isVerySmallHeight ? 12 : 20),
                      ],
                    ],
                  ),
                ),
              ),

              // Portfolio card section - positioned below the phone section
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 16),
                child: PortfolioCard(
                  isSmallScreen: true,
                  showTerminal: false,
                  onTerminalToggle: () {},
                  isCompactMode: isVerySmallHeight,
                ),
              ),

              // Bottom spacing for better scrolling experience
              SizedBox(height: isVerySmallHeight ? 30 : 60),
            ],
          ),
        ),
      ),
    );
  }
}

class DesktopLayout extends StatelessWidget {
  final bool isSmallScreen;
  final bool showPhone;
  final VoidCallback onShowPhone;
  final VoidCallback onHidePhone;
  final bool isVerySmallHeight;

  const DesktopLayout({
    super.key,
    required this.isSmallScreen,
    required this.showPhone,
    required this.onShowPhone,
    required this.onHidePhone,
    required this.isVerySmallHeight,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final phoneHeight = isVerySmallHeight
        ? screenHeight * 0.85
        : (isSmallScreen ? 650.0 : 750.0);

    return SafeArea(
      child: Row(
        children: [
          // Left side - Portfolio
          Expanded(
            flex: isSmallScreen ? 3 : 2,
            child: Padding(
              padding: EdgeInsets.all(isVerySmallHeight ? 12 : 20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PortfolioCard(
                      isSmallScreen: isSmallScreen,
                      showTerminal: false,
                      onTerminalToggle: () {},
                      isCompactMode: isVerySmallHeight,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Center - Phone display
          Expanded(
            flex: isSmallScreen ? 2 : 2,
            child: Center(
              child: Container(
                height: phoneHeight,
                constraints: BoxConstraints(
                  maxHeight: screenHeight * 0.9,
                  minHeight: isVerySmallHeight ? 400 : 500,
                ),
                child: PhoneDisplay(
                  showPhone: showPhone,
                  onShowPhone: onShowPhone,
                  onHidePhone: onHidePhone,
                  isCompactMode: isVerySmallHeight,
                ),
              ),
            ),
          ),

          // Right side - Terminal
          Expanded(
            flex: isSmallScreen ? 3 : 2,
            child: Padding(
              padding: EdgeInsets.all(isVerySmallHeight ? 12 : 20),
              child: ProfessionalTerminal(
                onShowPhone: onShowPhone,
                onHidePhone: onHidePhone,
                isSmallScreen: isSmallScreen,
                isCompactMode: isVerySmallHeight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PhoneDisplay extends StatelessWidget {
  final bool showPhone;
  final VoidCallback onShowPhone;
  final VoidCallback onHidePhone;
  final bool isCompactMode;

  const PhoneDisplay({
    super.key,
    required this.showPhone,
    required this.onShowPhone,
    required this.onHidePhone,
    this.isCompactMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return MobileFrame(
      isUnlocked: showPhone,
      isCompactMode: isCompactMode,
    );
  }
}

class ProfessionalTerminal extends StatefulWidget {
  final VoidCallback onShowPhone;
  final VoidCallback onHidePhone;
  final bool isSmallScreen;
  final bool isCompactMode;

  const ProfessionalTerminal({
    super.key,
    required this.onShowPhone,
    required this.onHidePhone,
    required this.isSmallScreen,
    this.isCompactMode = false,
  });

  @override
  State<ProfessionalTerminal> createState() => _ProfessionalTerminalState();
}

class _ProfessionalTerminalState extends State<ProfessionalTerminal> {
  final TextEditingController _inputController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, dynamic>> _terminalHistory = [
    {'text': 'Portfolio Terminal v2.0.1', 'type': 'system'},
    {'text': 'Connected to jay-jawalkar.dev', 'type': 'system'},
    {'text': 'Type "help" for available commands', 'type': 'info'},
    {'text': '', 'type': 'normal'},
    {'text': 'portfolio@jay-dev:~\$ ', 'type': 'prompt'},
  ];

  final String _currentDirectory = '~';
  final String _username = 'portfolio';
  final String _hostname = 'jay-dev';
  bool _showCursor = true;
  Timer? _cursorTimer;
  bool _deviceConnected = false;
  bool _isProcessing = false;

  final List<String> _commandHistory = [];

  @override
  void initState() {
    super.initState();

    // Auto-focus terminal after a brief delay
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(milliseconds: 500), () {
        if (mounted) {
          _focusNode.requestFocus();
        }
      });
    });

    // Blinking cursor
    _startCursorBlinking();
  }

  void _startCursorBlinking() {
    _cursorTimer?.cancel(); // Cancel any existing timer
    _cursorTimer = Timer.periodic(Duration(milliseconds: 600), (timer) {
      if (mounted) {
        setState(() {
          _showCursor = !_showCursor;
        });
      }
    });
  }

  void _stopCursorBlinking() {
    _cursorTimer?.cancel();
    setState(() {
      _showCursor = false; // Ensure cursor stops blinking
    });
  }

  @override
  void dispose() {
    _inputController.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    _cursorTimer?.cancel();
    super.dispose();
  }

  void _addToHistory(String text, String type) {
    setState(() {
      _terminalHistory.add({'text': text, 'type': type});
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 150),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _simulateProcessing() async {
    setState(() {
      _isProcessing = true;
    });
    _stopCursorBlinking(); // Stop cursor blinking during processing
    await Future.delayed(Duration(milliseconds: 800));
    setState(() {
      _isProcessing = false;
    });
    _startCursorBlinking(); // Resume cursor blinking after processing
  }

  void _handleCommand(String command) async {
    final trimmedCommand = command.trim();

    if (trimmedCommand.isEmpty) {
      _addNewPrompt();
      return;
    }

    // Add command to history
    _commandHistory.insert(0, trimmedCommand);

    // Display the command
    _addToHistory(
      '$_username@$_hostname:$_currentDirectory\$ $trimmedCommand',
      'command',
    );

    final cmd = trimmedCommand.toLowerCase();

    // Process commands
    if (cmd.startsWith('ssh ') ||
        cmd == 'connect device' ||
        cmd == 'device connect' ||
        cmd == 'cd device' ||
        cmd == 'start' ||
        cmd == 'flutter run' ||
        cmd == 'run device') {
      await _simulateProcessing();
      _addToHistory('Establishing secure connection...', 'info');
      await Future.delayed(Duration(milliseconds: 400));
      _addToHistory('Device authentication successful', 'success');
      _addToHistory('Mobile interface activated', 'success');
      _deviceConnected = true;
      widget.onShowPhone();
    } else if (cmd == 'disconnect' ||
        cmd == 'device disconnect' ||
        cmd == 'exit device') {
      await _simulateProcessing();
      _addToHistory('Terminating device connection...', 'info');
      await Future.delayed(Duration(milliseconds: 400));
      _addToHistory('Device disconnected safely', 'warning');
      _deviceConnected = false;
      widget.onHidePhone();
    } else if (cmd == 'ls' || cmd == 'dir') {
      _addToHistory('total 8', 'normal');
      _addToHistory(
        'drwxr-xr-x  2 portfolio portfolio 4096 Jan 15 10:30 projects',
        'normal',
      );
      _addToHistory(
        'drwxr-xr-x  2 portfolio portfolio 4096 Jan 15 10:30 skills',
        'normal',
      );
      _addToHistory(
        'drwxr-xr-x  2 portfolio portfolio 4096 Jan 15 10:30 experience',
        'normal',
      );
      _addToHistory(
        '-rw-r--r--  1 portfolio portfolio 2048 Jan 15 10:30 resume.pdf',
        'normal',
      );
      _addToHistory(
        '-rw-r--r--  1 portfolio portfolio 1024 Jan 15 10:30 contact.txt',
        'normal',
      );
      if (_deviceConnected) {
        _addToHistory(
          'drwxr-xr-x  2 portfolio portfolio 4096 Jan 15 10:30 mobile-apps',
          'success',
        );
      }
    } else if (cmd == 'pwd') {
      _addToHistory('/home/portfolio$_currentDirectory', 'normal');
    } else if (cmd == 'whoami') {
      _addToHistory('portfolio', 'normal');
    } else if (cmd == 'clear' || cmd == 'cls') {
      setState(() {
        _terminalHistory.clear();
        _terminalHistory.addAll([
          {'text': 'Portfolio Terminal v2.0.1', 'type': 'system'},
          {'text': 'Connected to jay-jawalkar.dev', 'type': 'system'},
          {'text': '', 'type': 'normal'},
        ]);
      });
    } else if (cmd == 'status' || cmd == 'info') {
      _addToHistory('System Information:', 'info');
      _addToHistory('Host: jay-jawalkar.dev', 'normal');
      _addToHistory('User: portfolio', 'normal');
      _addToHistory('Shell: /bin/bash', 'normal');
      _addToHistory(
        'Device Status: ${_deviceConnected ? "Connected" : "Disconnected"}',
        _deviceConnected ? 'success' : 'warning',
      );
      _addToHistory('Portfolio Status: Online', 'success');
    } else if (cmd == 'help' || cmd == '?') {
      _addToHistory('Available Commands:', 'info');
      _addToHistory('', 'normal');
      _addToHistory('Device Management:', 'info');
      _addToHistory('  connect device    - Connect to mobile device', 'normal');
      _addToHistory('  cd device    - Connect to mobile device', 'normal');
      _addToHistory('  flutter run    - Connect to mobile device', 'normal');
      _addToHistory('  run device    - Connect to mobile device', 'normal');
      _addToHistory('  start    - Connect to mobile device', 'normal');

      _addToHistory('  disconnect        - Disconnect mobile device', 'normal');
      _addToHistory('', 'normal');
      _addToHistory('System Commands:', 'info');
      _addToHistory('  ls, dir          - List directory contents', 'normal');
      _addToHistory('  pwd              - Show current directory', 'normal');
      _addToHistory('  whoami           - Show current user', 'normal');
      _addToHistory('  status, info     - Show system information', 'normal');
      _addToHistory('  clear, cls       - Clear terminal screen', 'normal');
      _addToHistory('  help, ?          - Show this help message', 'normal');
    } else if (cmd.startsWith('echo ')) {
      final message = trimmedCommand.substring(5);
      _addToHistory(message, 'normal');
    } else if (cmd == 'date') {
      _addToHistory(DateTime.now().toString(), 'normal');
    } else if (cmd == 'uptime') {
      _addToHistory('Portfolio has been running for 24/7 since 2024', 'normal');
    } else {
      _addToHistory('Command not found: $trimmedCommand', 'error');
      _addToHistory('Type "help" for available commands', 'info');
    }

    _addNewPrompt();
    _inputController.clear();
  }

  void _addNewPrompt() {
    _addToHistory('$_username@$_hostname:$_currentDirectory\$ ', 'prompt');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color:
              _deviceConnected
                  ? Colors.green.shade400.withOpacity(0.5)
                  : Colors.grey.shade600.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color:
                _deviceConnected
                    ? Colors.green.shade400.withOpacity(0.1)
                    : Colors.black.withOpacity(0.3),
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          // Terminal header
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: widget.isSmallScreen ? 12 : 16,
            ),
            decoration: BoxDecoration(
              color: Colors.grey.shade800,
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              border: Border(
                bottom: BorderSide(color: Colors.grey.shade700, width: 1),
              ),
            ),
            child: Row(
              children: [
                // Window controls
                Row(
                  children: [
                    _buildWindowControl(Colors.red.shade400),
                    SizedBox(width: 8),
                    _buildWindowControl(Colors.yellow.shade600),
                    SizedBox(width: 8),
                    _buildWindowControl(Colors.green.shade400),
                  ],
                ),
                SizedBox(width: 16),

                // Terminal title
                Expanded(
                  child: Text(
                    'Portfolio Terminal',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: widget.isSmallScreen ? 13 : 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                // Connection status
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color:
                        _deviceConnected
                            ? Colors.green.shade600
                            : Colors.grey.shade600,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 6),
                      Text(
                        _deviceConnected ? 'CONNECTED' : 'OFFLINE',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Terminal content
          Expanded(
            child: GestureDetector(
              onTap: () => _focusNode.requestFocus(),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(widget.isSmallScreen ? 12 : 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Terminal output
                    Expanded(
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ..._terminalHistory.map((entry) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 2),
                                child: Text(
                                  entry['text'],
                                  style: TextStyle(
                                    color: _getTextColor(entry['type']),
                                    fontFamily: 'Courier',
                                    fontSize: widget.isSmallScreen ? 12 : 13,
                                    height: 1.4,
                                    fontWeight:
                                        entry['type'] == 'command'
                                            ? FontWeight.w500
                                            : FontWeight.normal,
                                  ),
                                ),
                              );
                            }).toList(),

                            // Current input line
                            if (!_isProcessing)
                              Row(
                                children: [
                                  Text(
                                    '$_username@$_hostname:$_currentDirectory\$ ',
                                    style: TextStyle(
                                      color: Colors.green.shade400,
                                      fontFamily: 'Courier',
                                      fontSize: widget.isSmallScreen ? 12 : 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Expanded(
                                    child: TextField(
                                      controller: _inputController,
                                      focusNode: _focusNode,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: 'Courier',
                                        fontSize:
                                            widget.isSmallScreen ? 12 : 13,
                                      ),
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        isDense: true,
                                        contentPadding: EdgeInsets.zero,
                                      ),
                                      onSubmitted: _handleCommand,
                                    ),
                                  ),
                                  if (_showCursor)
                                    Container(
                                      width: 8,
                                      height: 16,
                                      color: Colors.white,
                                    ),
                                ],
                              )
                            else
                              Row(
                                children: [
                                  SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.blue.shade400,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Text(
                                    'Processing...',
                                    style: TextStyle(
                                      color: Colors.blue.shade400,
                                      fontFamily: 'Courier',
                                      fontSize: widget.isSmallScreen ? 12 : 13,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWindowControl(Color color) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Color _getTextColor(String type) {
    switch (type) {
      case 'system':
        return Colors.cyan.shade300;
      case 'command':
        return Colors.white;
      case 'prompt':
        return Colors.green.shade400;
      case 'success':
        return Colors.green.shade300;
      case 'error':
        return Colors.red.shade300;
      case 'warning':
        return Colors.orange.shade300;
      case 'info':
        return Colors.blue.shade300;
      default:
        return Colors.grey.shade300;
    }
  }
}

class PortfolioCard extends StatefulWidget {
  final bool isSmallScreen;
  final bool showTerminal;
  final VoidCallback onTerminalToggle;
  final bool isCompactMode;

  const PortfolioCard({
    super.key,
    required this.isSmallScreen,
    required this.showTerminal,
    required this.onTerminalToggle,
    this.isCompactMode = false,
  });

  @override
  State<PortfolioCard> createState() => _PortfolioCardState();
}

class _PortfolioCardState extends State<PortfolioCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 30 * (1 - _animation.value)),
          child: Opacity(
            opacity: _animation.value,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(widget.isSmallScreen ? 20 : 28),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.blue.shade400.withOpacity(0.3),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.shade400.withOpacity(0.1),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min, // Important for mobile
                    children: [
                      // Header
                      Text(
                        "FLUTTER DEVELOPER",
                        style: TextStyle(
                          color: Colors.blue.shade400,
                          fontSize: widget.isSmallScreen ? 12 : 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: widget.isSmallScreen ? 1.5 : 2,
                        ),
                      ),
                      SizedBox(height: widget.isSmallScreen ? 12 : 16),

                      Text(
                        "Jay Jawalkar",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: widget.isSmallScreen ? 22 : 32,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: widget.isSmallScreen ? 6 : 8),

                      Text(
                        "Mobile Application Developer",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: widget.isSmallScreen ? 14 : 18,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      SizedBox(height: widget.isSmallScreen ? 16 : 20),

                      Text(
                        widget.isSmallScreen
                            ? "Creating innovative mobile applications with Flutter. Focused on clean architecture and exceptional user experiences."
                            : "Crafting high-performance mobile applications with clean architecture, intuitive user interfaces, and seamless user experiences.",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: widget.isSmallScreen ? 13 : 16,
                          height: 1.5,
                        ),
                      ),
                      SizedBox(height: widget.isSmallScreen ? 20 : 24),

                      // Skills section
                      if (widget.isSmallScreen) ...[
                        // Compact skills for mobile
                        Text(
                          "Core Skills",
                          style: TextStyle(
                            color: Colors.blue.shade300,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _buildSkillChip("Flutter", true),
                            _buildSkillChip("Dart", true),
                            _buildSkillChip("UI/UX", true),
                            _buildSkillChip("Firebase", true),
                            _buildSkillChip("API Integration", true),
                            _buildSkillChip("State Management", true),
                          ],
                        ),
                      ] else ...[
                        // Full skills grid for desktop
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            _buildSkillChip("Flutter & Dart", false),
                            _buildSkillChip("State Management", false),
                            _buildSkillChip("UI/UX Design", false),
                            _buildSkillChip("API Integration", false),
                            _buildSkillChip("Clean Architecture", false),
                            _buildSkillChip("Firebase", false),
                          ],
                        ),
                      ],

                      // Terminal instruction for desktop only
                      if (!widget.isSmallScreen) ...[
                        SizedBox(height: 24),
                        Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade900.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.grey.shade700,
                              width: 1,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "How to Use:",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                "- Use the terminal on the right to interact with the mobile interface.",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "- Type 'connect device' to power on the mobile interface.",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "- Type 'disconnect' to power off the mobile interface.",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "- Explore commands like 'help' for more options.",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSkillChip(String skill, bool isSmall) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 10 : 16,
        vertical: isSmall ? 5 : 8,
      ),
      decoration: BoxDecoration(
        color: Colors.blue.shade400.withOpacity(0.1),
        borderRadius: BorderRadius.circular(isSmall ? 16 : 20),
        border: Border.all(
          color: Colors.blue.shade400.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(
        skill,
        style: TextStyle(
          color: Colors.blue.shade300,
          fontSize: isSmall ? 11 : 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
