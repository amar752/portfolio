import 'package:flutter/material.dart';
import 'package:portfolio/widgets/sections/aboutsection.dart';
import 'package:portfolio/widgets/sections/contactsection.dart';
import 'package:portfolio/widgets/sections/herosection.dart';
import 'package:portfolio/widgets/sections/projectsection.dart';
import 'package:portfolio/widgets/sections/skillsection.dart';
import '../widgets/navbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey skillsKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  void scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          NavBar(
            onNavigate: scrollToSection,
            aboutKey: aboutKey,
            projectsKey: projectsKey,
            skillsKey: skillsKey,
            contactKey: contactKey,
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  HeroSection(onViewWork: () => scrollToSection(projectsKey)),
                  AboutSection(key: aboutKey),
                  SkillsSection(key: skillsKey),
                  ProjectsSection(key: projectsKey),
                  ContactSection(key: contactKey),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
