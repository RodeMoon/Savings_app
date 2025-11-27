import 'package:flutter/material.dart';
import 'package:savings_app/model/spent.dart';
import 'package:savings_app/widgets/dashboard_spent.dart';
import 'package:savings_app/widgets/spent_list.dart';

class Bills extends StatefulWidget {
  const Bills({super.key});

  @override
  State<Bills> createState() => _BillsState();
}

class _BillsState extends State<Bills> {
  final List<Spent> _bills = [
    Spent(
      title: 'Electricity Bill',
      amount: 380.00,
      date: DateTime.now(),
      category: Category.utilities,
    ),
    Spent(
      title: 'Cinema date',
      amount: 214.00,
      date: DateTime.now(),
      category: Category.entertainment,
    ),
  ];

  void _addSpent(Spent spent) {
    setState(() {
      _bills.add(spent);
    });
  }

  void _newSpent() {
    showModalBottomSheet(
      isScrollControlled: false,
      context: context,
      builder: (context) => DashboardSpent(onAddSpent: _addSpent),
    );
  }

  void _deleteSpent(Spent spent) {
    setState(() {
      _bills.remove(spent);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Bills'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _newSpent,
            icon: const Icon(Icons.add_outlined),
            color: const Color.fromARGB(255, 179, 229, 171),
          ),
        ],
      ),
      body: SpentList(spentItems: _bills, onDelete: _deleteSpent),
    );
  }
}
