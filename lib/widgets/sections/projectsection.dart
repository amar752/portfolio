import 'package:flutter/material.dart';
import 'package:portfolio/models/projectmodel.dart';
import 'package:portfolio/widgets/projectcard.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final projects = [
      ProjectModel(
        title: 'E-Commerce App',
        description:
            'A full-featured e-commerce application with payment integration',
        tech: 'Flutter, Firebase, Stripe',
      ),
      ProjectModel(
        title: 'Social Media Dashboard',
        description: 'Analytics dashboard for social media metrics',
        tech: 'React, Node.js, MongoDB',
      ),
      ProjectModel(
        title: 'Task Management System',
        description: 'Collaborative task management with real-time updates',
        tech: 'Flutter, WebSockets, PostgreSQL',
      ),
      ProjectModel(
        title: 'Weather App',
        description: 'Beautiful weather forecast app with animations',
        tech: 'Flutter, REST API, Animations',
      ),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          children: [
            const Text(
              'Projects',
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 60),
            Wrap(
              spacing: 30,
              runSpacing: 30,
              alignment: WrapAlignment.center,
              children: projects
                  .map((project) => ProjectCard(project: project))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
