import 'package:flutter/material.dart';
import 'package:jay_jawalkar/constants/base_app.dart';

class EducationScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;

  const EducationScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _timelineController;
  late List<AnimationController> _cardControllers;
  late Animation<double> _fadeAnimation;

  // Your education data with minimal colors
  final List<Education> _educationList = [
    Education(
      level: 'Bachelor of Technology',
      degree: 'B.Tech in Computer Science',
      institution: 'Engineering College',
      duration: '2025 - 2028',
      grade: 'CGPA: 9',
      description:
          'Currently pursuing specialization in Software Engineering, Data Structures, Algorithms, and Mobile App Development. Focusing on Flutter development and modern programming practices.',
      subjects: [
        'Data Structures & Algorithms',
        'Software Engineering',
        'Database Management',
        'Mobile App Development',
        'Web Development',
        'Computer Networks',
        'Operating Systems',
        'Object-Oriented Programming',
      ],
      achievements: [
        'Developing multiple Flutter applications',
        'Participating in coding competitions',
        'Leading technical projects',
        'Maintaining excellent academic record',
      ],
      icon: Icons.school_outlined,
      color: const Color(0xFF2D3436),
      status: EducationStatus.inProgress,
    ),
    Education(
      level: 'Diploma',
      degree: 'Diploma in Computer Science',
      institution: 'Polytechnic College',
      duration: '2022 - 2025',
      grade: 'Percentage: 85%',
      description:
          'Foundation in computer science fundamentals, programming languages, and software development. Built strong technical skills in various programming domains.',
      subjects: [
        'Programming in C/C++',
        'Java Programming',
        'Web Technologies',
        'Database Systems',
        'Computer Graphics',
        'Software Testing',
        'Network Administration',
        'Digital Electronics',
      ],
      achievements: [
        'Top 10% of the class',
        'Best project award',
        'Technical society member',
        'Peer tutoring volunteer',
      ],
      icon: Icons.developer_mode_outlined,
      color: const Color(0xFF636E72),
      status: EducationStatus.completed,
    ),
    Education(
      level: 'Secondary Education',
      degree: 'Higher Secondary Certificate',
      institution: 'Angel English Medium School',
      duration: '2009 - 2022',
      grade: 'Percentage: 78%',
      description:
          'Completed secondary education with focus on Science and Mathematics. Developed strong analytical and problem-solving skills that formed the foundation for technical education.',
      subjects: [
        'Mathematics',
        'Physics',
        'Chemistry',
        'Computer Science',
        'English',
        'Environmental Science',
      ],
      achievements: [
        'Science stream topper',
        'Mathematics olympiad participant',
        'School coding club member',
        'Academic excellence award',
      ],
      icon: Icons.account_balance_outlined,
      color: const Color(0xFF74B9FF),
      status: EducationStatus.completed,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _timelineController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _cardControllers = List.generate(
      _educationList.length,
      (index) => AnimationController(
        duration: Duration(milliseconds: 600 + (index * 150)),
        vsync: this,
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();
    _timelineController.forward();

    // Stagger card animations
    for (int i = 0; i < _cardControllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 200), () {
        if (mounted) _cardControllers[i].forward();
      });
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _timelineController.dispose();
    for (var controller in _cardControllers) {
      controller.dispose();
    }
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
      child: _buildEducationContent(),
    );
  }

  Widget _buildEducationContent() {
    return Container(
      color: const Color(0xFFFAFBFC),
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: _buildEducationTimeline(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEducationTimeline() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          _buildSummaryCard(),
          const SizedBox(height: 32),
          ..._educationList.asMap().entries.map((entry) {
            int index = entry.key;
            Education education = entry.value;
            return _buildEducationCard(education, index);
          }).toList(),
          const SizedBox(height: 32),
          _buildSkillsHighlight(),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8EAED)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.analytics_outlined,
                color: Color(0xFF2D3436),
                size: 24,
              ),
              SizedBox(width: 12),
              Text(
                'Education Summary',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2D3436),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _buildSummaryItem(
                  'Years of Study',
                  '13+ Years',
                  Icons.schedule_outlined,
                ),
              ),
              Expanded(
                child: _buildSummaryItem(
                  'Degrees Earned',
                  '2 + 1 Pursuing',
                  Icons.workspace_premium_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildSummaryItem(
                  'Specialization',
                  'Computer Science',
                  Icons.computer_outlined,
                ),
              ),
              Expanded(
                child: _buildSummaryItem(
                  'Current Status',
                  'B.Tech Student',
                  Icons.school_outlined,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF636E72), size: 20),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2D3436),
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF636E72)),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildEducationCard(Education education, int index) {
    return AnimatedBuilder(
      animation: _cardControllers[index],
      builder: (context, child) {
        return Transform.translate(
          offset: Offset((1 - _cardControllers[index].value) * 50, 0),
          child: Opacity(
            opacity: _cardControllers[index].value,
            child: Container(
              margin: const EdgeInsets.only(bottom: 24),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTimelineIndicator(education, index),
                  const SizedBox(width: 24),
                  Expanded(child: _buildEducationDetails(education)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTimelineIndicator(Education education, int index) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: education.color, width: 2),
            boxShadow: [
              BoxShadow(
                color: education.color.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(education.icon, color: education.color, size: 20),
        ),
        if (index < _educationList.length - 1)
          AnimatedBuilder(
            animation: _timelineController,
            builder: (context, child) {
              return Container(
                width: 1,
                height: 80 * _timelineController.value,
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8EAED),
                  borderRadius: BorderRadius.circular(1),
                ),
              );
            },
          ),
      ],
    );
  }

  Widget _buildEducationDetails(Education education) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8EAED)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      education.level,
                      style: TextStyle(
                        fontSize: 12,
                        color: education.color,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      education.degree,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2D3436),
                      ),
                    ),
                  ],
                ),
              ),
              _buildStatusBadge(education.status),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 16,
                color: Colors.grey[500],
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  education.institution,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF636E72),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Fixed date and grade row layout
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 16,
                    color: Colors.grey[500],
                  ),
                  const SizedBox(width: 8),
                  Text(
                    education.duration,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF636E72),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.grade_outlined, size: 16, color: Colors.grey[500]),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FA),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFE8EAED)),
                      ),
                      child: Text(
                        education.grade,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF2D3436),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            education.description,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF636E72),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 20),
          _buildSubjectsSection(education),
          const SizedBox(height: 20),
          _buildAchievementsSection(education),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(EducationStatus status) {
    Color color =
        status == EducationStatus.completed
            ? const Color(0xFF00B894)
            : const Color(0xFFE17055);
    String text =
        status == EducationStatus.completed ? 'Completed' : 'In Progress';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

Widget _buildSubjectsSection(Education education) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Key Subjects',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFF2D3436),
        ),
      ),
      const SizedBox(height: 10),
      Wrap(
        spacing: 6,
        runSpacing: 6,
        children:
            education.subjects.take(6).map((subject) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFFE8EAED)),
                ),
                child: Text(
                  subject,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF636E72),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
      ),
    ],
  );
}

Widget _buildAchievementsSection(Education education) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Key Achievements',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFF2D3436),
        ),
      ),
      const SizedBox(height: 10),
      ...education.achievements.take(3).map((achievement) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 3,
                height: 3,
                margin: const EdgeInsets.only(top: 6, right: 10),
                decoration: const BoxDecoration(
                  color: Color(0xFF636E72),
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(
                child: Text(
                  achievement,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF636E72),
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    ],
  );
}

Widget _buildSkillsHighlight() {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFE8EAED)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.04),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(
              Icons.emoji_events_outlined,
              color: Color(0xFF2D3436),
              size: 24,
            ),
            SizedBox(width: 12),
            Text(
              'Skills Developed',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2D3436),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'Through my educational journey, I have developed strong expertise in:',
          style: TextStyle(fontSize: 14, color: Color(0xFF636E72), height: 1.6),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children:
              [
                'Flutter Development',
                'Mobile App Development',
                'Software Engineering',
                'Problem Solving',
                'Data Structures',
                'Database Design',
                'UI/UX Design',
                'Project Management',
              ].map((skill) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE8EAED)),
                  ),
                  child: Text(
                    skill,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF2D3436),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
        ),
      ],
    ),
  );
}

// Data Models
class Education {
  final String level;
  final String degree;
  final String institution;
  final String duration;
  final String grade;
  final String description;
  final List<String> subjects;
  final List<String> achievements;
  final IconData icon;
  final Color color;
  final EducationStatus status;

  Education({
    required this.level,
    required this.degree,
    required this.institution,
    required this.duration,
    required this.grade,
    required this.description,
    required this.subjects,
    required this.achievements,
    required this.icon,
    required this.color,
    required this.status,
  });
}

enum EducationStatus { completed, inProgress }
