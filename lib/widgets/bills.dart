import 'package:firebase_database/firebase_database.dart';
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
  final List<Spent> _bills = [];

  final database = FirebaseDatabase.instance.ref('bills');

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBills();
  }

  void _loadBills() {
    database.onValue.listen((event) {
      final data = event.snapshot.value;

      // Turn off loading on first event
      if (_isLoading && mounted) {
        setState(() {
          _isLoading = false;
        });
      }

      if (data == null) {
        if (mounted) setState(() => _bills.clear());
        return;
      }

      final Map<dynamic, dynamic> billsMap = data as Map;

      final loadedBills = billsMap.entries.map((entry) {
        return Spent.fromMap(
          entry.value as Map<dynamic, dynamic>,
          key: entry.key,
        );
      }).toList();

      if (mounted) {
        setState(() {
          _bills
            ..clear()
            ..addAll(loadedBills);
        });
      }
    });
  }

  void _addSpent(Spent spent) async {
    final newRef = database.push();

    try {
      await newRef.set({
        "id": spent.id,
        "title": spent.title,
        "amount": spent.amount,
        "date": spent.date.toIso8601String(),
        "category": spent.category.name,
        "paymentMethod": spent.paymentMethod.name,
      });
    } catch (e) {
      print("Error al guardar: $e");
    }
  }

  void _deleteSpent(Spent spent) async {
    if (spent.firebaseKey != null) {
      await database.child(spent.firebaseKey!).remove();

      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          duration: Duration(seconds: 2),
          content: Text('Bill deleted.'),
        ),
      );
    } else {
      print("Error: No se encontró la key de Firebase para este elemento");
    }
  }

  void _newSpent() {
    showModalBottomSheet(
      isScrollControlled: false,
      context: context,
      builder: (context) => DashboardSpent(onAddSpent: _addSpent),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text(
          'Bills',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 179, 229, 171),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black.withOpacity(0.75),
        elevation: 6,
        toolbarHeight: 68,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 28, 28, 28),
                Color.fromARGB(255, 48, 48, 48)
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: _newSpent,
            icon: const Icon(Icons.add_outlined),
            iconSize: 28,
            color: const Color.fromARGB(255, 179, 229, 171),
            tooltip: 'Add bill',
          ),
        ],
      ),
      body: _isLoading
          ? Center(
              child: SizedBox(
                width: 48,
                height: 48,
                child: CircularProgressIndicator(
                  strokeWidth: 4,
                  valueColor: AlwaysStoppedAnimation(
                    const Color.fromARGB(255, 179, 229, 171),
                  ),
                ),
              ),
            )
          : _bills.isEmpty
              ? Center(
                  child: Card(
                    color: Colors.black.withOpacity(0.6),
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24.0, vertical: 28.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.receipt_long,
                              size: 64,
                              color: Color.fromARGB(255, 179, 229, 171)),
                          SizedBox(height: 12),
                          Text(
                            'No current bills.',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Tap + to add a new bill',
                            style:
                                TextStyle(fontSize: 14, color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : SpentList(
                  spentItems: _bills,
                  onDelete: _deleteSpent,
                ),
    );
  }
}
