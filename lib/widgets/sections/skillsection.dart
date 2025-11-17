import 'package:flutter/material.dart';
import 'package:portfolio/models/skillmodel.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final skills = [
      SkillModel(name: 'Flutter', level: 0.9),
      SkillModel(name: 'Dart', level: 0.9),
      SkillModel(name: 'React', level: 0.8),
      SkillModel(name: 'Node.js', level: 0.75),
      SkillModel(name: 'Firebase', level: 0.85),
      SkillModel(name: 'UI/UX Design', level: 0.8),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      color: const Color(0xFF0d1117),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          children: [
            const Text(
              'Skills',
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 60),
            Wrap(
              spacing: 40,
              runSpacing: 40,
              alignment: WrapAlignment.center,
              children: skills
                  .map((skill) => _SkillItem(skill: skill))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _SkillItem extends StatelessWidget {
  final SkillModel skill;

  const _SkillItem({required this.skill});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            skill.name,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: skill.level,
              minHeight: 12,
              backgroundColor: Colors.grey[800],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
          ),
        ],
      ),
    );
  }
}
