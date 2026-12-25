import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/craft_model.dart';

class CraftService {
  CraftService({FirebaseFirestore? firestore}) : _providedFirestore = firestore;

  final FirebaseFirestore? _providedFirestore;
  late final FirebaseFirestore _firestore =
      _providedFirestore ?? FirebaseFirestore.instance;

  Future<List<CraftModel>> getPublishedCrafts() async {
    final snapshot = await _firestore
        .collection('activities')
        .where('library', isEqualTo: 'creative')
        .where('status', isEqualTo: 'published')
        .get();

    final crafts = snapshot.docs
        .map((doc) => CraftModel.fromMap(doc.id, doc.data()))
        .where((craft) => craft.title.isNotEmpty)
        .toList();
    crafts.sort((a, b) => a.title.compareTo(b.title));
    return crafts;
  }

  Future<CraftModel?> getCraftById(String id) async {
    final doc = await _firestore.collection('activities').doc(id).get();
    final data = doc.data();
    if (data == null ||
        data['library'] != 'creative' ||
        data['status'] != 'published') {
      return null;
    }
    return CraftModel.fromMap(doc.id, data);
  }
}
