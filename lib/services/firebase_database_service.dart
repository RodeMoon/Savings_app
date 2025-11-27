import 'package:firebase_database/firebase_database.dart';
import 'package:savings_app/model/spent.dart';

class FirebaseDatabaseService {
  final DatabaseReference _ref = FirebaseDatabase.instance.ref('bills');

  Future<String> insertSpent(Spent spent) async {
    final newRef = _ref.push();
    final key = newRef.key!;
    final map = spent.toMap()..['id'] = key;
    await newRef.set(map);
    return key;
  }

  // Elimina por key/id
  Future<void> deleteSpentById(String id) async {
    await _ref.child(id).remove();
  }

  Future<List<Spent>> getAllSpents() async {
    final snapshot = await _ref.get();
    if (!snapshot.exists) return [];

    final List<Spent> list = [];
    final data = snapshot.value as Map<dynamic, dynamic>;
    data.forEach((key, value) {
      // value es Map
      final map = Map<dynamic, dynamic>.from(value as Map);
      if (map['id'] == null || (map['id'] as String).isEmpty) {
        map['id'] = key;
      }
      list.add(Spent.fromMap(map));
    });
    return list;
  }
}
