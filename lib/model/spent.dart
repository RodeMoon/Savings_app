import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

enum Category { food, travel, entertainment, utilities, school, other }

const uuid = Uuid();
final format = DateFormat.yMd();

const categoryIcons = {
  Category.food: Icons.restaurant,
  Category.travel: Icons.flight,
  Category.entertainment: Icons.movie,
  Category.utilities: Icons.lightbulb,
  Category.school: Icons.school,
  Category.other: Icons.category,
};

class Spent {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;

  Spent({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = uuid.v4();

  String get formattedDate {
    return format.format(date);
  }
}
