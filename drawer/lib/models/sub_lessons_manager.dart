// models/sub_lessons_manager.dart
import 'package:flutter/material.dart';

class SubLesson {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String embeddedApp;
  final Map<String, dynamic> appData;

  SubLesson({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.embeddedApp,
    required this.appData,
  });

  static List<SubLesson> get sampleSubLessons {
    return [
      SubLesson(
        id: '4.1',
        title: 'Color Changer',
        description: 'Đổi màu nền ngẫu nhiên',
        icon: Icons.color_lens,
        color: Colors.purple,
        embeddedApp: 'color_changer',
        appData: {'type': 'color_changer', 'version': '1.0'},
      ),
      SubLesson(
        id: '4.2',
        title: 'Counter App',
        description: 'Đếm số tăng/giảm',
        icon: Icons.add_circle,
        color: Colors.blue,
        embeddedApp: 'counter',
        appData: {'type': 'counter', 'version': '1.0'},
      ),
      SubLesson(
        id: '4.3',
        title: 'Countdown Timer',
        description: 'Hẹn giờ đếm ngược',
        icon: Icons.timer,
        color: Colors.orange,
        embeddedApp: 'countdown',
        appData: {'type': 'countdown', 'version': '1.0'},
      ),
    ];
  }
}