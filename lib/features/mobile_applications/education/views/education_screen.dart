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

class _EducationScreenState extends State<EducationScreen> {
  final List<Education> _educationList = [
    Education(
      level: 'Bachelor of Technology',
      degree: 'B.Tech in Computer Science',
      institution: 'Engineering College',
      duration: '2025 - 2028',
      grade: 'CGPA: 9',
      description:
          'Specialization in Software Engineering, Data Structures, Algorithms, and Mobile App Development.',
      icon: Icons.school_outlined,
      color: const Color(0xFF2D3436),
      status: EducationStatus.inProgress,
    ),
    Education(
      level: 'Diploma',
      degree: 'Diploma in Computer Science',
      institution: 'JSPM Jayawantrao Sawant Polytechnic',
      duration: '2022 - 2025',
      grade: 'Percentage: 86%',
      description:
          'Foundation in computer science fundamentals, programming languages, and software development.',
      icon: Icons.developer_mode_outlined,
      color: const Color(0xFF636E72),
      status: EducationStatus.completed,
    ),
    Education(
      level: 'Secondary Education',
      degree: 'Secondary Certificate',
      institution: 'Angel English Medium School',
      duration: '2009 - 2022',
      grade: 'Percentage: 86%',
      description:
          'Focus on Science and Mathematics, developing analytical and problem-solving skills.',
      icon: Icons.account_balance_outlined,
      color: const Color(0xFF74B9FF),
      status: EducationStatus.completed,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BaseAppScreen(
      frameHeight: widget.frameHeight,
      frameWidth: widget.frameWidth,
      frameAspectRatio: widget.frameAspectRatio,
      title: 'Education',
      onBack: widget.onBack,
      child: _buildEducationContent(),
    );
  }

  Widget _buildEducationContent() {
    return Container(
      color: const Color(0xFFFAFBFC),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSummaryCard(),
              const SizedBox(height: 24),
              ..._educationList.map((education) => _buildEducationCard(education)).toList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE8EAED)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Education Summary',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D3436),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildSummaryItem('Years of Study', '13+ Years'),
              ),
              Expanded(
                child: _buildSummaryItem('Degrees Earned', '2 + 1 Pursuing'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildSummaryItem('Specialization', 'Computer Science'),
              ),
              Expanded(
                child: _buildSummaryItem('Current Status', 'B.Tech Student'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2D3436),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Color(0xFF636E72),
          ),
        ),
      ],
    );
  }

  Widget _buildEducationCard(Education education) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE8EAED)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(education.icon, color: education.color, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      education.level,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: education.color,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      education.degree,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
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
          Text(
            education.institution,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF636E72),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            education.duration,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF636E72),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            education.grade,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF636E72),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            education.description,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF636E72),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(EducationStatus status) {
    Color color =
        status == EducationStatus.completed ? const Color(0xFF00B894) : const Color(0xFFE17055);
    String text = status == EducationStatus.completed ? 'Completed' : 'In Progress';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// Data Models
class Education {
  final String level;
  final String degree;
  final String institution;
  final String duration;
  final String grade;
  final String description;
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
    required this.icon,
    required this.color,
    required this.status,
  });
}

enum EducationStatus { completed, inProgress }