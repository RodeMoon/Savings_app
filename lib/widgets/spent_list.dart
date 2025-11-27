import 'package:flutter/material.dart';
import 'package:savings_app/model/spent.dart';
import 'package:savings_app/widgets/spent_item.dart';

class SpentList extends StatelessWidget {
  final List<Spent> spentItems;
  final void Function(Spent spent) onDelete;

  const SpentList({
    super.key,
    required this.spentItems,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: spentItems.length,
      itemBuilder: (context, index) => Dismissible(
        key: ValueKey(spentItems[index]),
        onDismissed: (direction) {
          onDelete(spentItems[index]);
        },
        child: SpentItem(spent: spentItems[index]),
      ),
    );
  }
}
