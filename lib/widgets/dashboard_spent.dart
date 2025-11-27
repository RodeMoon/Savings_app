import 'package:flutter/material.dart';
import 'package:savings_app/model/spent.dart';

class DashboardSpent extends StatefulWidget {
  final void Function(Spent spent) onAddSpent;

  const DashboardSpent({super.key, required this.onAddSpent});

  @override
  State<DashboardSpent> createState() => _DashboardSpentState();
}

class _DashboardSpentState extends State<DashboardSpent> {
  final _selectedTitle = TextEditingController();
  final _selectedAmount = TextEditingController();
  DateTime? _selectedDate;
  Category _selectedCategory = Category.food;

  PaymentMethod _selectedPaymentType = PaymentMethod.cash;

  @override
  void dispose() {
    _selectedTitle.dispose();
    _selectedAmount.dispose();
    super.dispose();
  }

  void _showCalendar() async {
    final dateCalendar = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime.now(),
    );

    setState(() {
      _selectedDate = dateCalendar;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _selectedTitle,
            maxLength: 50,
            decoration: InputDecoration(
              label: Text('Title'),
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 16),
          TextField(
            controller: _selectedAmount,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              prefixText: '\$ ',
              label: Text('Amount'),
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Text(
                _selectedDate == null
                    ? 'Not selected date!'
                    : 'Picked date: ${format.format(_selectedDate!)}',
              ),
              IconButton(
                onPressed: _showCalendar,
                icon: Icon(Icons.calendar_month),
              ),
            ],
          ),
          Row(
            children: [
              Text('Select category: '),
              SizedBox(width: 16),
              DropdownButton(
                value: _selectedCategory,
                items: Category.values
                    .map(
                      (category) => DropdownMenuItem(
                        value: category,
                        child: Text(category.name.toLowerCase()),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value == null) {
                    return;
                  }
                  setState(() {
                    _selectedCategory = value;
                  });
                },
                hint: Text('Not selected'),
              ),
            ],
          ),

          SizedBox(height: 12),
          Row(
            children: [
              Text('Payment type: '),
              SizedBox(width: 12),
              DropdownButton<PaymentMethod>(
                value: _selectedPaymentType,
                items: PaymentMethod.values.map((pt) {
                  return DropdownMenuItem<PaymentMethod>(
                    value: pt,
                    child: Text(paymentMethodDisplayNames[pt] ?? pt.name),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value == null) return;
                  setState(() {
                    _selectedPaymentType = value;
                  });
                },
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            children: [
              ElevatedButton(
                onPressed: () async {
                  final enteredTitle = _selectedTitle.text;
                  final enteredAmount = double.tryParse(_selectedAmount.text);
                  if (enteredTitle.isEmpty ||
                      enteredAmount == null ||
                      enteredAmount <= 0 ||
                      _selectedDate == null) {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: Text('Invalid input'),
                        content: Text(
                          'Please enter a valid title, amount, date and category!',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: Text('Ok'),
                          ),
                        ],
                      ),
                    );
                    return;
                  }
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (ctx) =>
                        Center(child: CircularProgressIndicator()),
                  );
                  await Future.delayed(Duration(milliseconds: 300));
                  widget.onAddSpent(
                    Spent(
                      title: enteredTitle,
                      amount: enteredAmount,
                      date: _selectedDate!,
                      category: _selectedCategory,
                      paymentMethod: _selectedPaymentType,
                    ),
                  );
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Text('Save'),
              ),
              SizedBox(width: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Cancel'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
