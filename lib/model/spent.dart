import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

enum Category { food, travel, entertainment, utilities, school, other }

enum PaymentMethod { cash, creditCard, debitCard, digitalWallet, other }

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

const paymentMethodDisplayNames = {
  PaymentMethod.cash: 'Cash',
  PaymentMethod.creditCard: 'Credit Card',
  PaymentMethod.debitCard: 'Debit Card',
  PaymentMethod.digitalWallet: 'Digital Wallet',
  PaymentMethod.other: 'Other',
};

const paymentMethodIcons = {
  PaymentMethod.cash: Icons.money,
  PaymentMethod.creditCard: Icons.credit_card,
  PaymentMethod.debitCard: Icons.account_balance,
  PaymentMethod.digitalWallet: Icons.phone_iphone,
  PaymentMethod.other: Icons.payment,
};

class Spent {
  final String? firebaseKey;
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;
  final PaymentMethod paymentMethod;

  Spent({
    this.firebaseKey,
    String? id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    required this.paymentMethod,
  }) : id = id ?? uuid.v4();

  String get formattedDate {
    return format.format(date);
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
      'category': category.name,
      'paymentMethod': paymentMethod.name,
    };
  }

  factory Spent.fromMap(Map<dynamic, dynamic> map, {String? key}) {
    return Spent(
      firebaseKey: key,
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      amount: (map['amount'] is int)
          ? (map['amount'] as int).toDouble()
          : (map['amount'] as num).toDouble(),
      date: DateTime.parse(map['date'] as String),
      category: Category.values.firstWhere(
        (e) => e.name == map['category'],
        orElse: () => Category.other,
      ),
      paymentMethod: PaymentMethod.values.firstWhere(
        (e) => e.name == map['paymentMethod'],
        orElse: () => PaymentMethod.other,
      ),
    );
  }
}
