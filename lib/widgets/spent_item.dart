import 'package:flutter/material.dart';
import 'package:savings_app/model/spent.dart';

class SpentItem extends StatelessWidget {
  final Spent spent;
  const SpentItem({super.key, required this.spent});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: const Color.fromARGB(255, 214, 239, 207),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                spent.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: const Color.fromARGB(255, 77, 117, 44),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    '\$${spent.amount.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 49, 126, 55),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    spent.formattedDate,
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    categoryIcons[spent.category],
                    color: const Color.fromARGB(255, 103, 202, 109),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(
                    paymentMethodIcons[spent.paymentMethod],
                    size: 18,
                    color: const Color.fromARGB(255, 77, 117, 44),
                  ),
                  SizedBox(width: 8),
                  Text(
                    paymentMethodDisplayNames[spent.paymentMethod] ??
                        spent.paymentMethod.name,
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color.fromARGB(255, 50, 100, 50),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
