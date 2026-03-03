import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/location_model.dart';

class LocationRepository {

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveOfficeLocation(LocationModel location) async {

    await _firestore
        .collection("office_location")
        .doc("office")
        .set(location.toJson());

  }

}