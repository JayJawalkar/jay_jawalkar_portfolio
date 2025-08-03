import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jay_jawalkar/constants/base_app.dart';

class WeatherScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;

  const WeatherScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _cloudAnimationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _cloudAnimation;

  final PageController _pageController = PageController();
  int _currentPageIndex = 0;

  // Weather data for Pune
  final List<WeatherLocation> _locations = [
    WeatherLocation(
      city: 'Pune',
      state: 'Maharashtra',
      country: 'India',
      currentTemp: 28,
      condition: 'Partly Cloudy',
      icon: '⛅',
      highTemp: 32,
      lowTemp: 22,
      humidity: 65,
      windSpeed: 12,
      uvIndex: 6,
      visibility: 10,
      pressure: 1013,
      feelsLike: 31,
      sunrise: '06:15 AM',
      sunset: '06:45 PM',
      airQuality: 'Moderate',
      hourlyForecast: [
        HourlyWeather(time: 'Now', temp: 28, icon: '⛅', precipitation: 10),
        HourlyWeather(time: '1 PM', temp: 30, icon: '☀️', precipitation: 5),
        HourlyWeather(time: '2 PM', temp: 32, icon: '☀️', precipitation: 0),
        HourlyWeather(time: '3 PM', temp: 31, icon: '⛅', precipitation: 15),
        HourlyWeather(time: '4 PM', temp: 29, icon: '☁️', precipitation: 20),
        HourlyWeather(time: '5 PM', temp: 27, icon: '🌦️', precipitation: 40),
        HourlyWeather(time: '6 PM', temp: 25, icon: '🌧️', precipitation: 60),
        HourlyWeather(time: '7 PM', temp: 24, icon: '🌧️', precipitation: 70),
      ],
      dailyForecast: [
        DailyWeather(
          day: 'Today',
          icon: '⛅',
          high: 32,
          low: 22,
          precipitation: 30,
        ),
        DailyWeather(
          day: 'Tomorrow',
          icon: '🌧️',
          high: 26,
          low: 20,
          precipitation: 80,
        ),
        DailyWeather(
          day: 'Wednesday',
          icon: '⛈️',
          high: 24,
          low: 18,
          precipitation: 90,
        ),
        DailyWeather(
          day: 'Thursday',
          icon: '🌦️',
          high: 27,
          low: 19,
          precipitation: 60,
        ),
        DailyWeather(
          day: 'Friday',
          icon: '☀️',
          high: 30,
          low: 21,
          precipitation: 10,
        ),
        DailyWeather(
          day: 'Saturday',
          icon: '☀️',
          high: 33,
          low: 23,
          precipitation: 5,
        ),
        DailyWeather(
          day: 'Sunday',
          icon: '⛅',
          high: 31,
          low: 22,
          precipitation: 20,
        ),
      ],
    ),
    WeatherLocation(
      city: 'Mumbai',
      state: 'Maharashtra',
      country: 'India',
      currentTemp: 32,
      condition: 'Sunny',
      icon: '☀️',
      highTemp: 35,
      lowTemp: 26,
      humidity: 75,
      windSpeed: 8,
      uvIndex: 8,
      visibility: 12,
      pressure: 1012,
      feelsLike: 36,
      sunrise: '06:20 AM',
      sunset: '06:50 PM',
      airQuality: 'Poor',
      hourlyForecast: [],
      dailyForecast: [],
    ),
    WeatherLocation(
      city: 'Delhi',
      state: 'Delhi',
      country: 'India',
      currentTemp: 25,
      condition: 'Hazy',
      icon: '🌫️',
      highTemp: 28,
      lowTemp: 18,
      humidity: 55,
      windSpeed: 15,
      uvIndex: 5,
      visibility: 6,
      pressure: 1015,
      feelsLike: 27,
      sunrise: '06:30 AM',
      sunset: '06:40 PM',
      airQuality: 'Unhealthy',
      hourlyForecast: [],
      dailyForecast: [],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _cloudAnimationController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
      ),
    );

    _cloudAnimation = Tween<double>(begin: -1.0, end: 1.0).animate(
      CurvedAnimation(parent: _cloudAnimationController, curve: Curves.linear),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _cloudAnimationController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseAppScreen(
      color: Colors.blue.shade500,
      frameHeight: widget.frameHeight,
      frameWidth: widget.frameWidth,
      frameAspectRatio: widget.frameAspectRatio,
      title: 'Weather',
      onBack: widget.onBack,
      child: _buildWeatherContent(),
    );
  }

  Widget _buildWeatherContent() {
    return Container(
      decoration: _buildBackgroundGradient(_locations[_currentPageIndex]),
      child: Stack(
        children: [
          // Animated Background
          _buildAnimatedBackground(),

          // Main Content
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _locations.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentPageIndex = index;
                      });
                      HapticFeedback.lightImpact();
                    },
                    itemBuilder: (context, index) {
                      return _buildWeatherPage(_locations[index]);
                    },
                  ),
                ),
              );
            },
          ),

          // Top Bar
          _buildTopBar(),

          // Page Indicators
          _buildPageIndicators(),
        ],
      ),
    );
  }

  BoxDecoration _buildBackgroundGradient(WeatherLocation location) {
    List<Color> colors;
    final hour = DateTime.now().hour;

    if (location.condition.contains('Rain') ||
        location.condition.contains('Storm')) {
      colors = [const Color(0xFF4A5568), const Color(0xFF2D3748)];
    } else if (location.condition.contains('Cloud')) {
      colors = [const Color(0xFF4299E1), const Color(0xFF2B6CB0)];
    } else if (hour >= 6 && hour < 18) {
      colors = [const Color(0xFF4299E1), const Color(0xFF3182CE)];
    } else {
      colors = [const Color(0xFF2D3748), const Color(0xFF1A202C)];
    }

    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: colors,
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: _cloudAnimation,
      builder: (context, child) {
        return Stack(
          children: [
            Positioned(
              top: 100,
              left: _cloudAnimation.value * widget.frameWidth,
              child: Opacity(
                opacity: 0.3,
                child: Container(
                  width: 60,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 150,
              left: (_cloudAnimation.value - 0.3) * widget.frameWidth,
              child: Opacity(
                opacity: 0.2,
                child: Container(
                  width: 80,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTopBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.location_on, color: Colors.white),
              onPressed: _showLocationPicker,
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.list, color: Colors.white),
              onPressed: _showLocationsList,
            ),
            IconButton(
              icon: const Icon(Icons.more_horiz, color: Colors.white),
              onPressed: _showMoreOptions,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicators() {
    return Positioned(
      bottom: 60,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(_locations.length, (index) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: _currentPageIndex == index ? 20 : 8,
            height: 8,
            decoration: BoxDecoration(
              color:
                  _currentPageIndex == index
                      ? Colors.white
                      : Colors.white.withOpacity(0.4),
              borderRadius: BorderRadius.circular(4),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildWeatherPage(WeatherLocation location) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(5, 10, 5, 100),
      child: Column(
        children: [
          // Location and Time
          _buildLocationHeader(location),
          const SizedBox(height: 10),

          // Current Weather
          _buildCurrentWeather(location),
          const SizedBox(height: 10),

          // Hourly Forecast
          _buildHourlyForecast(location),
          const SizedBox(height: 10),

          // Daily Forecast
          _buildDailyForecast(location),
          const SizedBox(height: 10),

          // Weather Details
          _buildWeatherDetails(location),
          const SizedBox(height: 10),

          // Air Quality
          _buildAirQuality(location),
        ],
      ),
    );
  }

  Widget _buildLocationHeader(WeatherLocation location) {
    return Column(
      children: [
        Text(
          location.city,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w300,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${location.state}, ${location.country}',
          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12),
        ),
        const SizedBox(height: 8),
        Text(
          _getCurrentTime(),
          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildCurrentWeather(WeatherLocation location) {
    return Column(
      children: [
        Text(location.icon, style: const TextStyle(fontSize: 25)),
        const SizedBox(height: 16),
        Text(
          '${location.currentTemp}°',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w200,
            height: 1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          location.condition,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w300,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'H:${location.highTemp}° L:${location.lowTemp}°',
          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildHourlyForecast(WeatherLocation location) {
    return Container(
      height: 180,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.access_time, color: Colors.white, size: 16),
              const SizedBox(width: 8),
              const Text(
                'HOURLY FORECAST',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: location.hourlyForecast.length,
              itemBuilder: (context, index) {
                final hour = location.hourlyForecast[index];
                return Container(
                  width: 70,
                  margin: const EdgeInsets.only(right: 8),
                  child: Column(
                    children: [
                      Text(
                        hour.time,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 10,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(hour.icon, style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 4),
                      if (hour.precipitation > 0) ...[
                        Text(
                          '${hour.precipitation}%',
                          style: TextStyle(
                            color: Colors.blue[200],
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(height: 2),
                      ],
                      Text(
                        '${hour.temp}°',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyForecast(WeatherLocation location) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.calendar_today, color: Colors.white, size: 16),
              SizedBox(width: 8),
              Text(
                '7-DAY FORECAST',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...location.dailyForecast.map((day) => _buildDailyForecastItem(day)),
        ],
      ),
    );
  }

  Widget _buildDailyForecastItem(DailyWeather day) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              day.day,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
          Text(day.icon, style: const TextStyle(fontSize: 16)),
          if (day.precipitation > 0) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${day.precipitation}%',
                style: TextStyle(color: Colors.blue[200], fontSize: 10),
              ),
            ),
          ],
          const Spacer(),
          Text(
            '${day.low}°',
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: 12,
            ),
          ),
          Text(
            '${day.high}°',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherDetails(WeatherLocation location) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildDetailItem(
                  'FEELS LIKE',
                  '${location.feelsLike}°',
                  Icons.thermostat,
                ),
              ),
              Expanded(
                child: _buildDetailItem(
                  'HUMIDITY',
                  '${location.humidity}%',
                  Icons.water_drop,
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white24, height: 32),
          Row(
            children: [
              Expanded(
                child: _buildDetailItem(
                  'WIND',
                  '${location.windSpeed} km/h',
                  Icons.air,
                ),
              ),
              Expanded(
                child: _buildDetailItem(
                  'UV INDEX',
                  '${location.uvIndex}',
                  Icons.wb_sunny,
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white24, height: 32),
          Row(
            children: [
              Expanded(
                child: _buildDetailItem(
                  'VISIBILITY',
                  '${location.visibility} km',
                  Icons.visibility,
                ),
              ),
              Expanded(
                child: _buildDetailItem(
                  'PRESSURE',
                  '${location.pressure} mb',
                  Icons.speed,
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white24, height: 32),
          Row(
            children: [
              Expanded(
                child: _buildDetailItem(
                  'SUNRISE',
                  location.sunrise,
                  Icons.wb_sunny_outlined,
                ),
              ),
              Expanded(
                child: _buildDetailItem(
                  'SUNSET',
                  location.sunset,
                  Icons.brightness_3,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white, size: 16),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w300,
          ),
        ),
      ],
    );
  }

  Widget _buildAirQuality(WeatherLocation location) {
    Color qualityColor;
    switch (location.airQuality) {
      case 'Good':
        qualityColor = Colors.green;
        break;
      case 'Moderate':
        qualityColor = Colors.yellow;
        break;
      case 'Poor':
        qualityColor = Colors.orange;
        break;
      case 'Unhealthy':
        qualityColor = Colors.red;
        break;
      default:
        qualityColor = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.air, color: Colors.white, size: 16),
              SizedBox(width: 8),
              Text(
                'AIR QUALITY',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: qualityColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                location.airQuality,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getCurrentTime() {
    final now = DateTime.now();
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  void _showLocationPicker() {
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
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Text(
                    'Weather Locations',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
                ...List.generate(_locations.length, (index) {
                  final location = _locations[index];
                  return ListTile(
                    leading: Text(
                      location.icon,
                      style: const TextStyle(fontSize: 12),
                    ),
                    title: Text(location.city),
                    subtitle: Text(
                      '${location.currentTemp}° • ${location.condition}',
                    ),
                    trailing:
                        _currentPageIndex == index
                            ? const Icon(Icons.check, color: Colors.blue)
                            : null,
                    onTap: () {
                      Navigator.pop(context);
                      _pageController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                  );
                }),
                const SizedBox(height: 20),
              ],
            ),
          ),
    );
  }

  void _showLocationsList() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => DraggableScrollableSheet(
            initialChildSize: 0.8,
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
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Row(
                          children: [
                            const Text(
                              'Weather',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              icon: const Icon(Icons.add, color: Colors.blue),
                              onPressed: () {
                                Navigator.pop(context);
                                _showStatusMessage(
                                  'Add location feature coming soon!',
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          controller: scrollController,
                          itemCount: _locations.length,
                          itemBuilder: (context, index) {
                            final location = _locations[index];
                            return Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 8,
                              ),
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey[200]!),
                              ),
                              child: Row(
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        location.city,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        '${_getCurrentTime()} • ${location.condition}',
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  Column(
                                    children: [
                                      Text(
                                        location.icon,
                                        style: const TextStyle(fontSize: 25),
                                      ),
                                      Text(
                                        '${location.currentTemp}°',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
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
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      _buildMoreOption('Refresh', Icons.refresh),
                      _buildMoreOption('Share Weather', Icons.share),
                      _buildMoreOption('Weather Map', Icons.map),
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
class WeatherLocation {
  final String city;
  final String state;
  final String country;
  final int currentTemp;
  final String condition;
  final String icon;
  final int highTemp;
  final int lowTemp;
  final int humidity;
  final int windSpeed;
  final int uvIndex;
  final int visibility;
  final int pressure;
  final int feelsLike;
  final String sunrise;
  final String sunset;
  final String airQuality;
  final List<HourlyWeather> hourlyForecast;
  final List<DailyWeather> dailyForecast;

  WeatherLocation({
    required this.city,
    required this.state,
    required this.country,
    required this.currentTemp,
    required this.condition,
    required this.icon,
    required this.highTemp,
    required this.lowTemp,
    required this.humidity,
    required this.windSpeed,
    required this.uvIndex,
    required this.visibility,
    required this.pressure,
    required this.feelsLike,
    required this.sunrise,
    required this.sunset,
    required this.airQuality,
    required this.hourlyForecast,
    required this.dailyForecast,
  });
}

class HourlyWeather {
  final String time;
  final int temp;
  final String icon;
  final int precipitation;

  HourlyWeather({
    required this.time,
    required this.temp,
    required this.icon,
    required this.precipitation,
  });
}

class DailyWeather {
  final String day;
  final String icon;
  final int high;
  final int low;
  final int precipitation;

  DailyWeather({
    required this.day,
    required this.icon,
    required this.high,
    required this.low,
    required this.precipitation,
  });
}
