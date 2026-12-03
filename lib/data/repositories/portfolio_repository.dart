import 'package:flutter/material.dart';

import '../models/portfolio_project.dart';
import '../models/skill.dart';

class PortfolioRepository {
  const PortfolioRepository();

  List<Skill> get skills => const [
    Skill('Java', Icons.code_rounded, 'Backend'),
    Skill('Spring Boot', Icons.hub_outlined, 'Backend'),
    Skill('Flutter', Icons.phone_android_rounded, 'Mobile'),
    Skill('Dart', Icons.code_rounded, 'Mobile'),
    Skill('MySQL', Icons.storage_rounded, 'Backend'),
    Skill('SQL', Icons.table_chart_outlined, 'Data'),
    Skill('Apache Spark', Icons.bolt_rounded, 'Data'),
    Skill('Hadoop', Icons.dns_outlined, 'Data'),
    Skill('Docker', Icons.inventory_2_outlined, 'Tools'),
    Skill('Git', Icons.commit_rounded, 'Tools'),
    Skill('GitHub', Icons.code_rounded, 'Tools'),
    Skill('REST APIs', Icons.api_rounded, 'Backend'),
    Skill('Linux', Icons.terminal_rounded, 'Tools'),
    Skill('React', Icons.web_rounded, 'Frontend'),
  ];

  List<PortfolioProject> get projects => const [
    PortfolioProject(
      title: 'AI Based Road Work Coordination System',
      description: 'Final Year Project focused on improving road work coordination and management through a modern web-based system. Designed to streamline road work tracking, coordination, monitoring, and management processes.',
      technologies: ['Spring Boot', 'React', 'MySQL'],
      accent: 0xFF8B7CFF,
      githubUrl: 'https://github.com/awaisAliShah99/AI_BasedRoad_Work_cord.git',
      isFeatured: true,
    ),
    PortfolioProject(
      title: 'Smart Attendance System',
      description: 'Attendance management solution with Flutter mobile application and Spring Boot backend. Includes role-based functionality and attendance tracking.',
      technologies: ['Flutter', 'Spring Boot', 'Java', 'MySQL'],
      accent: 0xFF32C8D6,
      githubUrl: 'https://github.com/awaisAliShah99/smart-attendance.git',
    ),
    PortfolioProject(
      title: 'Expense Tracker Pro',
      description: 'Personal expense tracking Android application developed using Flutter. Helps users monitor income, expenses, and financial activities.',
      technologies: ['Flutter', 'Dart'],
      accent: 0xFFF5A35B,
      githubUrl: 'https://github.com/awaisAliShah99/expense_tracker_pro.git',
    ),
    PortfolioProject(
      title: 'QuranClass Pro',
      description: 'Flutter-based Android application designed for Quran learning and class management.',
      technologies: ['Flutter', 'Dart'],
      accent: 0xFF8E9DFF,
      githubUrl: 'https://github.com/awaisAliShah99/QuranClass-Pro.git',
    ),
  ];
}
