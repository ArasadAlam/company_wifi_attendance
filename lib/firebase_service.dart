import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  static Future<Map<String, dynamic>?> getOfficeLocation(
      String companyId) async {
    final doc = await _firestore
        .collection('company_locations')
        .doc(companyId)
        .get();

    if (!doc.exists) return null;
    return doc.data();
  }
}
