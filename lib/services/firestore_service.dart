import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gk_02/models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<List<UserModel>> getAllUsers() async {
    final snapshot = await _db.collection('users').get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return UserModel.fromDocs(docs: data);
    }).toList();
  }

  Future<bool> deleteUser({required email}) async {
    try {
      await _db.collection('users').doc(email).delete();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateUser({required UserModel user}) async {
    try {
      await _db.collection('users').doc(user.email).set({
        'email': user.email,
        'username': user.username,
        'password': user.password,
        'image_url': user.imageUrl,
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<UserModel?> getUserByEmailPassword({
    required String email,
    required String password,
  }) async {
    log('$email - $password');
    final snapshot = await _db
        .collection('users')
        .where('email', isEqualTo: email)
        .where('password', isEqualTo: password)
        .get();

    if (snapshot.docs.isEmpty) {
      return null;
    }

    return UserModel.fromDocs(docs: snapshot.docs.first.data());
  }
}
