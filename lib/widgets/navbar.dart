import 'package:flutter/material.dart';

class NavBar extends StatelessWidget {
  final Function(GlobalKey) onNavigate;
  final GlobalKey aboutKey;
  final GlobalKey projectsKey;
  final GlobalKey skillsKey;
  final GlobalKey contactKey;

  const NavBar({
    Key? key,
    required this.onNavigate,
    required this.aboutKey,
    required this.projectsKey,
    required this.skillsKey,
    required this.contactKey,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0E27).withOpacity(0.95),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Portfolio',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Row(
            children: [
              _NavButton(text: 'About', onPressed: () => onNavigate(aboutKey)),
              _NavButton(
                text: 'Skills',
                onPressed: () => onNavigate(skillsKey),
              ),
              _NavButton(
                text: 'Projects',
                onPressed: () => onNavigate(projectsKey),
              ),
              _NavButton(
                text: 'Contact',
                onPressed: () => onNavigate(contactKey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const _NavButton({required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
