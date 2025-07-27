import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:jay_jawalkar/constants/base_app.dart';

class SettingsScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;

  const SettingsScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Settings state variables
  bool _airplaneMode = false;
  bool _wifi = true;
  bool _bluetooth = true;
  bool _cellularData = true;
  bool _personalHotspot = false;
  bool _vpn = false;

  bool _doNotDisturb = false;


  final bool _locationServices = true;
  final bool _findMyPhone = true;

  double _brightness = 0.7;
  double _textSize = 0.5;

  final String _selectedWallpaper = 'Dynamic';
  final String _selectedRingtone = 'Reflection';
  String _selectedWifi = 'Jay\'s iPhone';
  final String _deviceName = 'Jay\'s iPhone';

  // Connected devices
  final List<String> _connectedBluetoothDevices = ['AirPods Pro'];
  final List<String> _availableWifiNetworks = [
    'Guest Network',
    'Office WiFi',
    'Home Network',
  ];

  @override
  Widget build(BuildContext context) {
    return BaseAppScreen(
      frameHeight: widget.frameHeight,
      frameWidth: widget.frameWidth,
      frameAspectRatio: widget.frameAspectRatio,
      title: '',
      onBack: widget.onBack,
      child: _buildSettingsContent(),
    );
  }

  Widget _buildSettingsContent() {
    return ListView(
      children: [
        // Header with Search
        Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'Settings',
                    style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.search, color: Colors.blue),
                    onPressed: () => _showSearchSettings(),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Search Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  decoration: const InputDecoration(
                    icon: Icon(Icons.search, color: Colors.grey),
                    hintText: 'Search Settings',
                    border: InputBorder.none,
                  ),
                  onChanged: (query) => _searchSettings(query),
                ),
              ),
            ],
          ),
        ),

        // Profile Section with more functionality
        _buildEnhancedProfileSection(),

        const SizedBox(height: 20),

        // Quick Actions
        _buildQuickActionsSection(),

        const SizedBox(height: 20),

        // Connectivity Settings with enhanced functionality
        _buildSectionGroup([
          _buildToggleItem(
            icon: Icons.airplanemode_active,
            iconColor: Colors.orange,
            title: 'Airplane Mode',
            value: _airplaneMode,
            onChanged: (value) {
              setState(() {
                _airplaneMode = value;
                if (value) {
                  _wifi = false;
                  _bluetooth = false;
                  _cellularData = false;
                }
              });
              _showStatusMessage(
                _airplaneMode
                    ? 'Airplane Mode enabled'
                    : 'Airplane Mode disabled',
              );
            },
          ),
          _buildNavigationItem(
            icon: Icons.wifi,
            iconColor: _wifi ? Colors.blue : Colors.grey,
            title: 'Wi-Fi',
            subtitle: _airplaneMode ? 'Off' : (_wifi ? _selectedWifi : 'Off'),
            onTap: () => _showWifiSettings(),
            enabled: !_airplaneMode,
          ),
          _buildNavigationItem(
            icon: Icons.bluetooth,
            iconColor: _bluetooth ? Colors.blue : Colors.grey,
            title: 'Bluetooth',
            subtitle:
                _airplaneMode
                    ? 'Off'
                    : (_bluetooth
                        ? '${_connectedBluetoothDevices.length} Connected'
                        : 'Off'),
            onTap: () => _showBluetoothSettings(),
            enabled: !_airplaneMode,
          ),
          _buildNavigationItem(
            icon: Icons.cell_tower,
            iconColor: _cellularData ? Colors.green : Colors.grey,
            title: 'Cellular',
            subtitle:
                _airplaneMode ? 'Off' : (_cellularData ? 'Verizon' : 'Off'),
            onTap: () => _showCellularSettings(),
            enabled: !_airplaneMode,
          ),
          _buildToggleItem(
            icon: Icons.wifi_tethering,
            iconColor: Colors.green,
            title: 'Personal Hotspot',
            value: _personalHotspot && !_airplaneMode,
            onChanged:
                _airplaneMode
                    ? null
                    : (value) {
                      setState(() => _personalHotspot = value);
                      _showStatusMessage(
                        _personalHotspot
                            ? 'Hotspot enabled'
                            : 'Hotspot disabled',
                      );
                    },
          ),
          _buildToggleItem(
            icon: Icons.vpn_lock,
            iconColor: Colors.blue,
            title: 'VPN',
            value: _vpn && !_airplaneMode,
            onChanged:
                _airplaneMode
                    ? null
                    : (value) {
                      setState(() => _vpn = value);
                      _showStatusMessage(
                        _vpn ? 'VPN connected' : 'VPN disconnected',
                      );
                    },
          ),
        ]),

        const SizedBox(height: 20),

        // Enhanced Notifications & Sounds
        _buildSectionGroup([
          _buildNavigationItem(
            icon: Icons.notifications,
            iconColor: Colors.red,
            title: 'Notifications',
            subtitle: _doNotDisturb ? 'Do Not Disturb On' : 'Enabled',
            onTap: () => _showNotificationSettings(),
          ),
          _buildNavigationItem(
            icon: Icons.volume_up,
            iconColor: Colors.red,
            title: 'Sounds & Haptics',
            subtitle: 'Ringtone: $_selectedRingtone',
            onTap: () => _showSoundsSettings(),
          ),
          _buildToggleItem(
            icon: Icons.do_not_disturb,
            iconColor: Colors.purple,
            title: 'Do Not Disturb',
            value: _doNotDisturb,
            onChanged: (value) {
              setState(() => _doNotDisturb = value);
              _showStatusMessage(
                _doNotDisturb
                    ? 'Do Not Disturb enabled'
                    : 'Do Not Disturb disabled',
              );
            },
          ),
          _buildNavigationItem(
            icon: Icons.access_time,
            iconColor: Colors.purple,
            title: 'Screen Time',
            subtitle: 'See daily usage',
            onTap: () => _showScreenTimeSettings(),
          ),
        ]),

        const SizedBox(height: 20),

        // Display & Brightness
        _buildSectionGroup([
          _buildSliderItem(
            icon: Icons.brightness_6,
            iconColor: Colors.blue,
            title: 'Display & Brightness',
            value: _brightness,
            onChanged: (value) => setState(() => _brightness = value),
            subtitle: '${(_brightness * 100).round()}%',
          ),
          _buildNavigationItem(
            icon: Icons.text_fields,
            iconColor: Colors.blue,
            title: 'Text Size',
            subtitle: _getTextSizeLabel(),
            onTap: () => _showTextSizeSettings(),
          ),
          _buildNavigationItem(
            icon: Icons.wallpaper,
            iconColor: Colors.cyan,
            title: 'Wallpaper',
            subtitle: _selectedWallpaper,
            onTap: () => _showWallpaperSettings(),
          ),
        ]),

        const SizedBox(height: 20),

        // Enhanced General Settings
        _buildSectionGroup([
          _buildNavigationItem(
            icon: Icons.info,
            iconColor: Colors.grey,
            title: 'About',
            subtitle: _deviceName,
            onTap: () => _showAboutSettings(),
          ),
          _buildNavigationItem(
            icon: Icons.system_update,
            iconColor: Colors.red,
            title: 'Software Update',
            subtitle: 'iOS 17.2 • Up to date',
            onTap: () => _showSoftwareUpdate(),
          ),
          _buildNavigationItem(
            icon: Icons.storage,
            iconColor: Colors.blue,
            title: 'iPhone Storage',
            subtitle: '128 GB • 64 GB Available',
            onTap: () => _showStorageSettings(),
          ),
          _buildNavigationItem(
            icon: Icons.language,
            iconColor: Colors.grey,
            title: 'Language & Region',
            subtitle: 'English (US)',
            onTap: () => _showLanguageSettings(),
          ),
        ]),

        const SizedBox(height: 20),

        // Privacy & Security Enhanced
        _buildSectionGroup([
          _buildNavigationItem(
            icon: Icons.privacy_tip,
            iconColor: Colors.blue,
            title: 'Privacy & Security',
            subtitle:
                _locationServices
                    ? 'Location Services On'
                    : 'Location Services Off',
            onTap: () => _showPrivacySettings(),
          ),
          _buildNavigationItem(
            icon: Icons.fingerprint,
            iconColor: Colors.red,
            title: 'Touch ID & Passcode',
            subtitle: 'Enabled',
            onTap: () => _showSecuritySettings(),
          ),
          _buildNavigationItem(
            icon: Icons.find_in_page,
            iconColor: Colors.green,
            title: 'Find My',
            subtitle: _findMyPhone ? 'On' : 'Off',
            onTap: () => _showFindMySettings(),
          ),
        ]),

        const SizedBox(height: 20),

        // Enhanced App Settings
        _buildSectionGroup([
          _buildNavigationItem(
            icon: Icons.mail,
            iconColor: Colors.blue,
            title: 'Mail',
            subtitle: '3 accounts',
            onTap: () => _showAppSettings('Mail'),
          ),
          _buildNavigationItem(
            icon: Icons.contacts,
            iconColor: Colors.grey,
            title: 'Contacts',
            subtitle: 'Default Account: iCloud',
            onTap: () => _showAppSettings('Contacts'),
          ),
          _buildNavigationItem(
            icon: Icons.calendar_today,
            iconColor: Colors.red,
            title: 'Calendar',
            subtitle: 'Default Calendar: Home',
            onTap: () => _showAppSettings('Calendar'),
          ),
          _buildNavigationItem(
            icon: Icons.note,
            iconColor: Colors.orange,
            title: 'Notes',
            subtitle: 'Default Account: iCloud',
            onTap: () => _showAppSettings('Notes'),
          ),
          _buildNavigationItem(
            icon: Icons.camera_alt,
            iconColor: Colors.grey,
            title: 'Camera',
            subtitle: 'Formats: Most Compatible',
            onTap: () => _showAppSettings('Camera'),
          ),
        ]),

        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildEnhancedProfileSection() {
    return GestureDetector(
      onTap: () => _showAppleIdSettings(),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.purple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Icon(Icons.person, color: Colors.white, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Jay Jawalkar',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Apple ID, iCloud, Media & Purchases',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        'Signed In',
                        style: TextStyle(fontSize: 12, color: Colors.green),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionsSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _buildQuickActionCard(
              icon: Icons.wifi,
              title: 'Wi-Fi',
              isEnabled: _wifi && !_airplaneMode,
              onTap: () {
                if (!_airplaneMode) {
                  setState(() => _wifi = !_wifi);
                  _showStatusMessage(
                    _wifi ? 'Wi-Fi enabled' : 'Wi-Fi disabled',
                  );
                }
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildQuickActionCard(
              icon: Icons.bluetooth,
              title: 'Bluetooth',
              isEnabled: _bluetooth && !_airplaneMode,
              onTap: () {
                if (!_airplaneMode) {
                  setState(() => _bluetooth = !_bluetooth);
                  _showStatusMessage(
                    _bluetooth ? 'Bluetooth enabled' : 'Bluetooth disabled',
                  );
                }
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildQuickActionCard(
              icon: Icons.do_not_disturb,
              title: 'Do Not Disturb',
              isEnabled: _doNotDisturb,
              onTap: () {
                setState(() => _doNotDisturb = !_doNotDisturb);
                _showStatusMessage(
                  _doNotDisturb
                      ? 'Do Not Disturb enabled'
                      : 'Do Not Disturb disabled',
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionCard({
    required IconData icon,
    required String title,
    required bool isEnabled,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isEnabled ? Colors.blue.withOpacity(0.1) : Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isEnabled ? Colors.blue : Colors.grey[300]!,
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: isEnabled ? Colors.blue : Colors.grey, size: 24),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isEnabled ? Colors.blue : Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionGroup(List<Widget> items) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children:
            items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;

              return Column(
                children: [
                  item,
                  if (index < items.length - 1)
                    Container(
                      margin: const EdgeInsets.only(left: 60),
                      height: 1,
                      color: Colors.grey[200],
                    ),
                ],
              );
            }).toList(),
      ),
    );
  }

  Widget _buildToggleItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required bool value,
    required ValueChanged<bool>? onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: onChanged == null ? Colors.grey : iconColor,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: onChanged == null ? Colors.grey : Colors.black,
              ),
            ),
          ),
          CupertinoSwitch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
    bool enabled = true,
  }) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: enabled ? iconColor : Colors.grey,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(icon, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: enabled ? Colors.black : Colors.grey,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: enabled ? Colors.grey : Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSliderItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required double value,
    required ValueChanged<double> onChanged,
    String? subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: iconColor,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const Spacer(),
                    if (subtitle != null)
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                SliderTheme(
                  data: SliderThemeData(
                    trackHeight: 4,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 8,
                    ),
                    overlayShape: const RoundSliderOverlayShape(
                      overlayRadius: 16,
                    ),
                  ),
                  child: Slider(
                    value: value,
                    onChanged: onChanged,
                    activeColor: Colors.blue,
                    inactiveColor: Colors.grey[300],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Enhanced Settings Methods
  void _showAppleIdSettings() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Apple ID Settings'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDialogItem('iCloud', 'Syncing'),
                _buildDialogItem('Media & Purchases', 'Signed In'),
                _buildDialogItem('Find My', 'On'),
                _buildDialogItem('Screen Time', 'Sharing Across Devices'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
            ],
          ),
    );
  }

  void _showWifiSettings() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Wi-Fi Networks'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  title: const Text('Wi-Fi'),
                  value: _wifi,
                  onChanged:
                      _airplaneMode
                          ? null
                          : (value) {
                            setState(() => _wifi = value);
                            Navigator.pop(context);
                          },
                ),
                const Divider(),
                if (_wifi && !_airplaneMode) ...[
                  ListTile(
                    title: Text(_selectedWifi),
                    subtitle: const Text('Connected'),
                    leading: const Icon(Icons.wifi, color: Colors.blue),
                    trailing: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),
                  ),
                  const Divider(),
                  ..._availableWifiNetworks.map(
                    (network) => ListTile(
                      title: Text(network),
                      leading: const Icon(Icons.wifi),
                      onTap: () {
                        setState(() => _selectedWifi = network);
                        Navigator.pop(context);
                        _showStatusMessage('Connected to $network');
                      },
                    ),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
            ],
          ),
    );
  }

  void _showBluetoothSettings() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Bluetooth'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  title: const Text('Bluetooth'),
                  value: _bluetooth,
                  onChanged:
                      _airplaneMode
                          ? null
                          : (value) {
                            setState(() => _bluetooth = value);
                            Navigator.pop(context);
                          },
                ),
                const Divider(),
                if (_bluetooth && !_airplaneMode) ...[
                  const Text(
                    'Connected Devices',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  ..._connectedBluetoothDevices.map(
                    (device) => ListTile(
                      title: Text(device),
                      subtitle: const Text('Connected'),
                      leading: const Icon(Icons.headphones, color: Colors.blue),
                      trailing: IconButton(
                        icon: const Icon(Icons.info_outline),
                        onPressed: () => _showDeviceInfo(device),
                      ),
                    ),
                  ),
                  const Divider(),
                  const Text(
                    'Available Devices',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  ListTile(
                    title: const Text('Jay\'s MacBook'),
                    leading: const Icon(Icons.laptop),
                    onTap: () => _connectBluetoothDevice('Jay\'s MacBook'),
                  ),
                  ListTile(
                    title: const Text('Apple Watch'),
                    leading: const Icon(Icons.watch),
                    onTap: () => _connectBluetoothDevice('Apple Watch'),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
            ],
          ),
    );
  }

  void _showTextSizeSettings() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Text Size'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Drag the slider to change the size of text.'),
                const SizedBox(height: 20),
                Text(
                  'Sample Text',
                  style: TextStyle(fontSize: 12 + (_textSize * 12)),
                ),
                Slider(
                  value: _textSize,
                  onChanged: (value) => setState(() => _textSize = value),
                  divisions: 6,
                  label: _getTextSizeLabel(),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
            ],
          ),
    );
  }

  void _showSoftwareUpdate() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Software Update'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'iOS 17.2',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text('Your software is up to date.'),
                const SizedBox(height: 16),
                const Text('Last checked: Today at 2:30 PM'),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    const Text('Automatic Updates: On'),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
            ],
          ),
    );
  }

  void _showStorageSettings() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('iPhone Storage'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                LinearProgressIndicator(
                  value: 0.5,
                  backgroundColor: Colors.grey[300],
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
                ),
                const SizedBox(height: 8),
                const Text('64 GB of 128 GB Used'),
                const SizedBox(height: 16),
                _buildStorageItem('Photos', '24 GB', Colors.green),
                _buildStorageItem('Apps', '18 GB', Colors.blue),
                _buildStorageItem('System', '12 GB', Colors.grey),
                _buildStorageItem('Other', '10 GB', Colors.orange),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
            ],
          ),
    );
  }

  Widget _buildStorageItem(String title, String size, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(title)),
          Text(size, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  void _connectBluetoothDevice(String device) {
    setState(() {
      _connectedBluetoothDevices.add(device);
    });
    Navigator.pop(context);
    _showStatusMessage('Connected to $device');
  }

  void _showDeviceInfo(String device) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(device),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDialogItem('Battery', '85%'),
                _buildDialogItem('Connection', 'Strong'),
                _buildDialogItem('Audio Quality', 'High'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Disconnect'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
            ],
          ),
    );
  }

  Widget _buildDialogItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(value, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  String _getTextSizeLabel() {
    final sizes = ['XS', 'S', 'M', 'L', 'XL', 'XXL', 'XXXL'];
    return sizes[(_textSize * 6).round()];
  }

  void _showStatusMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.black87,
      ),
    );
  }

  void _searchSettings(String query) {
    // In a real app, this would filter the settings list
    if (query.isNotEmpty) {
      _showStatusMessage('Searching for "$query"...');
    }
  }

  void _showSearchSettings() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Search Settings'),
            content: const TextField(
              decoration: InputDecoration(
                hintText: 'Enter search term...',
                border: OutlineInputBorder(),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Search'),
              ),
            ],
          ),
    );
  }

  // Placeholder methods for other settings
  void _showCellularSettings() => _showSettingsDialog('Cellular Settings', [
    'Cellular Data: On',
    'Data Roaming: Off',
  ]);
  void _showNotificationSettings() =>
      _showSettingsDialog('Notifications', ['Allow Notifications: On']);
  void _showSoundsSettings() =>
      _showSettingsDialog('Sounds & Haptics', ['Ringtone: $_selectedRingtone']);
  void _showScreenTimeSettings() =>
      _showSettingsDialog('Screen Time', ['Daily Average: 4h 32m']);
  void _showWallpaperSettings() =>
      _showSettingsDialog('Wallpaper', ['Current: $_selectedWallpaper']);
  void _showAboutSettings() => _showSettingsDialog('About', [
    'Device Name: $_deviceName',
    'Model: iPhone 14',
  ]);
  void _showLanguageSettings() =>
      _showSettingsDialog('Language & Region', ['iPhone Language: English']);
  void _showPrivacySettings() => _showSettingsDialog('Privacy & Security', [
    'Location Services: ${_locationServices ? "On" : "Off"}',
  ]);
  void _showSecuritySettings() =>
      _showSettingsDialog('Touch ID & Passcode', ['Touch ID: Enabled']);
  void _showFindMySettings() => _showSettingsDialog('Find My', [
    'Find My iPhone: ${_findMyPhone ? "On" : "Off"}',
  ]);
  void _showAppSettings(String app) => _showSettingsDialog('$app Settings', [
    'Notifications: On',
    'Background Refresh: On',
  ]);

  void _showSettingsDialog(String title, List<String> items) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(title),
            content: Container(
              width: double.maxFinite,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: items.length,
                itemBuilder:
                    (context, index) =>
                        ListTile(title: Text(items[index]), dense: true),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
            ],
          ),
    );
  }
}
