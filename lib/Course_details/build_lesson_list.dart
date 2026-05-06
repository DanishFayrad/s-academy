
import 'package:flutter/cupertino.dart';
import 'build_lesson_card.dart';

Widget buildLessonsList() {
  return Column(
    children: [
      LessonCard(
        index: 1,
        thumbnail: 'assets/lessons/lesson_1.png',
        duration: '1:10min',
        title: 'Z2M: Zero to Millionaire Day 1',
        progress: 0.6, controller: null,
      ),
      const SizedBox(height: 12),
      LessonCard(
        index: 2,
        thumbnail: 'assets/lessons/lesson_1.png',
        duration: '1:10min',
        title: 'Z2M: Zero to Millionaire Day 1',
        progress: 0.4, controller: null,
      ),
      const SizedBox(height: 12),
      LessonCard(
        index: 3,
        thumbnail: 'assets/lessons/lesson_2.png',
        duration: '15:10min',
        title: 'Reprogram Your Brain for Success',
        progress: 0.3, controller: null,
      ),
      const SizedBox(height: 12),
      LessonCard(
        index: 4,
        thumbnail: 'assets/lessons/lesson_3.png',
        duration: '22:56min',
        title: 'Part 1 - Inner Game of Selling',
        progress: 0.8, controller: null,
      ),
      const SizedBox(height: 12),
      LessonCard(
        index: 5,
        thumbnail: 'assets/images/course_1.png',
        duration: '22:46min',
        title: 'Part 2 - Inner Game of Selling',
        progress: 0.0, controller: null,
      ),
    ],
  );
}
