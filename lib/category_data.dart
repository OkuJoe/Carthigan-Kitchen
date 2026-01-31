// this screen shows the data that will be used in our category \
import 'package:flutter/material.dart';

class CategoryData {
  const CategoryData({
    required this.id,
    required this.title,
    this.color = Colors.orangeAccent,
  });
  final String id;
  final String title;
  final Color color;
}
