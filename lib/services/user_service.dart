import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Original method - Save user data to Firestore after sign up (basic)
  Future<void> saveUserToFirestore(String fullName, String email) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'fullName': fullName,
          'email': email,
          'createdAt': DateTime.now(),
          'campusCredits': 0.0,
          'profileImage': '',
          'role': 'student', // default role
          'phone': '', // empty phone for compatibility
        });
        print('User data saved to Firestore');
      }
    } catch (e) {
      print('Error saving user: $e');
      throw e;
    }
  }

  // Updated method - Save user with role, phone number, and optional additional data
  Future<void> saveUserToFirestoreWithRole(
    String fullName,
    String email,
    String phone,
    String role, {
    Map<String, dynamic>?
        additionalData, // ✅ optional প্যারামিটার যোগ করা হয়েছে
  }) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        final Map<String, dynamic> userData = {
          'uid': user.uid,
          'fullName': fullName,
          'email': email,
          'phone': phone,
          'role': role, // 'student', 'vendor', or 'delivery'
          'createdAt': DateTime.now(),
          'campusCredits': 0.0,
          'profileImage': '',
          'emailVerified': false,
          'isActive': true,
          'createdAtTimestamp': FieldValue.serverTimestamp(),
        };

        // ✅ additionalData থাকলে merge করুন
        if (additionalData != null) {
          userData.addAll(additionalData);
        }

        await _firestore.collection('users').doc(user.uid).set(userData);
        print('User data with role saved to Firestore');
      }
    } catch (e) {
      print('Error saving user with role: $e');
      throw e;
    }
  }

  // ✅ নতুন মেথড: শুধু varsityName আপডেট করার জন্য
  Future<void> updateUserVarsityName(String varsityName) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('users').doc(user.uid).update({
          'varsityName': varsityName,
        });
        print('Varsity name updated successfully');
      }
    } catch (e) {
      print('Error updating varsity name: $e');
      throw e;
    }
  }

  // Get current user data from Firestore
  Future<Map<String, dynamic>?> getCurrentUserData() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DocumentSnapshot doc =
            await _firestore.collection('users').doc(user.uid).get();
        if (doc.exists) {
          return doc.data() as Map<String, dynamic>;
        }
      }
      return null;
    } catch (e) {
      print('Error getting user: $e');
      return null;
    }
  }

  // Update user profile information
  Future<bool> updateUserProfile({
    String? fullName,
    String? phone,
    String? profileImageUrl,
    String? varsityName, // ✅ varsityName যোগ করা হয়েছে
  }) async {
    try {
      User? user = _auth.currentUser;
      if (user == null) return false;

      Map<String, dynamic> updateData = {};
      if (fullName != null) updateData['fullName'] = fullName;
      if (phone != null) updateData['phone'] = phone;
      if (profileImageUrl != null) updateData['profileImage'] = profileImageUrl;
      if (varsityName != null)
        updateData['varsityName'] = varsityName; // ✅ যোগ করা হয়েছে

      updateData['updatedAt'] = DateTime.now();

      await _firestore.collection('users').doc(user.uid).update(updateData);
      print('User profile updated');
      return true;
    } catch (e) {
      print('Error updating profile: $e');
      return false;
    }
  }

  // Upload profile image to Firebase Storage
  Future<String?> uploadProfileImage(File imageFile) async {
    try {
      User? user = _auth.currentUser;
      if (user == null) return null;

      // Create a reference to the image
      final ref = _storage.ref().child('profile_images/${user.uid}.jpg');

      // Upload the image
      await ref.putFile(imageFile);

      // Get download URL
      String downloadUrl = await ref.getDownloadURL();

      // Update Firestore with the image URL
      await _firestore.collection('users').doc(user.uid).update({
        'profileImage': downloadUrl,
      });

      return downloadUrl;
    } catch (e) {
      print('Error uploading image: $e');
      return null;
    }
  }

  // Update user credits
  Future<void> updateCredits(double amount) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('users').doc(user.uid).update({
          'campusCredits': FieldValue.increment(amount),
        });
      }
    } catch (e) {
      print('Error updating credits: $e');
    }
  }

  // Get user credits
  Future<double> getUserCredits() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DocumentSnapshot doc =
            await _firestore.collection('users').doc(user.uid).get();
        if (doc.exists) {
          return (doc.data() as Map<String, dynamic>)['campusCredits'] ?? 0.0;
        }
      }
      return 0.0;
    } catch (e) {
      print('Error getting credits: $e');
      return 0.0;
    }
  }

  // Update user role (for vendors/delivery boys)
  Future<bool> updateUserRole(String newRole) async {
    try {
      User? user = _auth.currentUser;
      if (user == null) return false;

      await _firestore.collection('users').doc(user.uid).update({
        'role': newRole,
        'roleUpdatedAt': DateTime.now(),
      });
      print('User role updated to: $newRole');
      return true;
    } catch (e) {
      print('Error updating role: $e');
      return false;
    }
  }

  // Get users by role (e.g., all vendors, all delivery boys)
  Future<List<Map<String, dynamic>>> getUsersByRole(String role) async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('users')
          .where('role', isEqualTo: role)
          .get();

      return querySnapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();
    } catch (e) {
      print('Error getting users by role: $e');
      return [];
    }
  }

  // Check if email is already registered
  Future<bool> isEmailRegistered(String email) async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('users')
          .where('email', isEqualTo: email)
          .limit(1)
          .get();

      return querySnapshot.docs.isNotEmpty;
    } catch (e) {
      print('Error checking email: $e');
      return false;
    }
  }

  // Delete user account (with cleanup)
  Future<bool> deleteUserAccount() async {
    try {
      User? user = _auth.currentUser;
      if (user == null) return false;

      // Delete user data from Firestore
      await _firestore.collection('users').doc(user.uid).delete();

      // Delete profile image from Storage if exists
      try {
        await _storage.ref().child('profile_images/${user.uid}.jpg').delete();
      } catch (e) {
        // Image might not exist, ignore error
        print('No profile image to delete');
      }

      // Delete the authentication user
      await user.delete();

      print('User account deleted successfully');
      return true;
    } catch (e) {
      print('Error deleting account: $e');
      return false;
    }
  }
}
