import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class VendorProfileTab extends StatefulWidget {
  const VendorProfileTab({super.key});

  @override
  State<VendorProfileTab> createState() => _VendorProfileTabState();
}

class _VendorProfileTabState extends State<VendorProfileTab> {
  bool autoAccept = true;
  bool holidayMode = false;
  bool isLoading = true;

  // Dynamic restaurant data from Firebase
  String restaurantName = "";
  String rating = "0";
  String reviews = "0";
  String address = "";
  String phone = "";
  String timing = "10:00 AM - 10:00 PM (Everyday)";
  String cuisine = "";
  String todayEarning = "0";
  String todayOrders = "0";
  String weekEarning = "0";
  String weekOrders = "0";
  String preparationTime = "15";
  String? coverImageUrl;
  String? logoImageUrl;
  String vendorId = "";

  // Controllers for editing
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _timingController = TextEditingController();
  final TextEditingController _cuisineController = TextEditingController();
  final TextEditingController _prepTimeController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadVendorData();
  }

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    _timingController.dispose();
    _cuisineController.dispose();
    _prepTimeController.dispose();
    super.dispose();
  }

  Future<void> _loadVendorData() async {
    if (!mounted) return;

    setState(() {
      isLoading = true;
    });

    try {
      User? currentUser = _auth.currentUser;

      if (currentUser != null) {
        vendorId = currentUser.uid;

        // First try to get from vendors collection
        DocumentSnapshot vendorDoc =
            await _firestore.collection('vendors').doc(currentUser.uid).get();

        if (vendorDoc.exists && mounted) {
          final data = vendorDoc.data() as Map<String, dynamic>;

          setState(() {
            restaurantName = data['restaurantName'] ??
                data['fullName'] ??
                currentUser.displayName ??
                "Restaurant Name";
            phone = data['phone'] ?? "";
            address = data['address'] ?? "";
            rating = data['rating']?.toString() ?? "0";
            reviews = data['reviews']?.toString() ?? "0";
            timing = data['timing'] ?? "10:00 AM - 10:00 PM (Everyday)";
            cuisine = data['cuisine'] ?? "";
            todayEarning = data['todayEarning']?.toString() ?? "0";
            todayOrders = data['todayOrders']?.toString() ?? "0";
            weekEarning = data['weekEarning']?.toString() ?? "0";
            weekOrders = data['weekOrders']?.toString() ?? "0";
            preparationTime = data['preparationTime']?.toString() ?? "15";
            coverImageUrl = data['coverImageUrl'];
            logoImageUrl = data['logoImageUrl'];
            isLoading = false;
          });
        } else {
          // If no vendor data, try to get from users collection
          DocumentSnapshot userDoc =
              await _firestore.collection('users').doc(currentUser.uid).get();

          if (userDoc.exists && mounted) {
            final data = userDoc.data() as Map<String, dynamic>;
            setState(() {
              restaurantName = data['fullName'] ??
                  data['name'] ??
                  currentUser.displayName ??
                  "Restaurant Name";
              phone = data['phone'] ?? "";
              address = data['address'] ?? "";
              isLoading = false;
            });
          } else if (mounted) {
            setState(() {
              restaurantName = currentUser.displayName ?? "Restaurant Name";
              phone = currentUser.phoneNumber ?? "";
              isLoading = false;
            });
          }
        }
      } else if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      print("Error loading vendor data: $e");
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> _uploadProfileImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image == null) return;

      setState(() {
        isLoading = true;
      });

      // Upload to Firebase Storage
      final ref = _storage.ref().child('vendor_logos/$vendorId.jpg');
      await ref.putFile(File(image.path));
      final downloadUrl = await ref.getDownloadURL();

      // Save to Firestore
      await _firestore.collection('vendors').doc(vendorId).set({
        'logoImageUrl': downloadUrl,
        'restaurantName': restaurantName,
      }, SetOptions(merge: true));

      setState(() {
        logoImageUrl = downloadUrl;
        isLoading = false;
      });

      _showSnackBar(context, "Profile picture updated successfully!");
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      _showSnackBar(context, "Failed to upload image: $e");
    }
  }

  Future<void> _uploadCoverImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image == null) return;

      setState(() {
        isLoading = true;
      });

      final ref = _storage.ref().child('vendor_covers/$vendorId.jpg');
      await ref.putFile(File(image.path));
      final downloadUrl = await ref.getDownloadURL();

      await _firestore.collection('vendors').doc(vendorId).set({
        'coverImageUrl': downloadUrl,
      }, SetOptions(merge: true));

      setState(() {
        coverImageUrl = downloadUrl;
        isLoading = false;
      });

      _showSnackBar(context, "Cover image updated successfully!");
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      _showSnackBar(context, "Failed to upload cover image: $e");
    }
  }

  Future<void> _updateField(
      String field, String value, String successMessage) async {
    if (value.trim().isEmpty) return;

    try {
      await _firestore.collection('vendors').doc(vendorId).set({
        field: value.trim(),
      }, SetOptions(merge: true));

      setState(() {
        if (field == 'address') address = value.trim();
        if (field == 'phone') phone = value.trim();
        if (field == 'timing') timing = value.trim();
        if (field == 'cuisine') cuisine = value.trim();
        if (field == 'preparationTime') preparationTime = value.trim();
      });

      _showSnackBar(context, successMessage);
    } catch (e) {
      _showSnackBar(context, "Failed to update: $e");
    }
  }

  void _showEditDialog(
      String title, String field, String currentValue, String successMessage) {
    final controller = TextEditingController(text: currentValue);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(title),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            labelText: title,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          maxLines: field == 'address' ? 3 : 1,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green[800]),
            onPressed: () {
              Navigator.pop(context);
              _updateField(field, controller.text, successMessage);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1200;

    final appBarPadding = isSmallScreen ? 12.0 : (isTablet ? 15.0 : 18.0);
    final titleSize = isSmallScreen ? 22.0 : (isTablet ? 26.0 : 28.0);
    final iconSize = isSmallScreen ? 22.0 : (isTablet ? 24.0 : 26.0);
    final coverHeight = isSmallScreen ? 140.0 : (isTablet ? 160.0 : 180.0);
    final logoSize = isSmallScreen ? 90.0 : (isTablet ? 100.0 : 110.0);
    final logoIconSize = isSmallScreen ? 35.0 : (isTablet ? 40.0 : 45.0);
    final cameraIconSize = isSmallScreen ? 32.0 : (isTablet ? 36.0 : 40.0);
    final cameraIconInner = isSmallScreen ? 16.0 : (isTablet ? 18.0 : 20.0);
    final restaurantNameSize = isSmallScreen ? 26.0 : (isTablet ? 30.0 : 34.0);
    final infoTextSize = isSmallScreen ? 13.0 : (isTablet ? 15.0 : 16.0);
    final sectionTitleSize = isSmallScreen ? 18.0 : (isTablet ? 22.0 : 24.0);
    final earningAmountSize = isSmallScreen ? 24.0 : (isTablet ? 28.0 : 30.0);
    final buttonHeight = isSmallScreen ? 50.0 : (isTablet ? 55.0 : 60.0);
    final buttonFontSize = isSmallScreen ? 16.0 : (isTablet ? 18.0 : 22.0);

    final spacingSmall = isSmallScreen ? 8.0 : (isTablet ? 10.0 : 12.0);
    final spacingMedium = isSmallScreen ? 16.0 : (isTablet ? 18.0 : 20.0);
    final spacingLarge = isSmallScreen ? 20.0 : (isTablet ? 24.0 : 28.0);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(
                  color: Colors.green,
                ),
              )
            : SingleChildScrollView(
                child: Column(
                  children: [
                    /// APP BAR (Title Centered)
                    Padding(
                      padding: EdgeInsets.all(appBarPadding),
                      child: Row(
                        children: [
                          const SizedBox(width: 40),
                          Expanded(
                            child: Center(
                              child: Text(
                                "Restaurant Profile",
                                style: TextStyle(
                                  fontSize: titleSize,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green[800],
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              _showSnackBar(context, "Settings - Coming Soon");
                            },
                            child: Icon(
                              Icons.settings,
                              color: Colors.black,
                              size: iconSize,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// COVER IMAGE (Click to change)
                    GestureDetector(
                      onTap: _uploadCoverImage,
                      child: Stack(
                        children: [
                          Container(
                            height: coverHeight,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: coverImageUrl != null &&
                                        coverImageUrl!.isNotEmpty
                                    ? NetworkImage(coverImageUrl!)
                                    : const NetworkImage(
                                        "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4",
                                      ) as ImageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 10,
                            right: 10,
                            child: Container(
                              height: cameraIconSize,
                              width: cameraIconSize,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.6),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                                size: cameraIconInner,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// PROFILE LOGO (Blank - Click to upload)
                    SizedBox(height: spacingMedium),
                    GestureDetector(
                      onTap: _uploadProfileImage,
                      child: Container(
                        height: logoSize,
                        width: logoSize,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: Colors.green[800]!, width: 3),
                        ),
                        child: logoImageUrl != null && logoImageUrl!.isNotEmpty
                            ? ClipOval(
                                child: Image.network(
                                  logoImageUrl!,
                                  fit: BoxFit.cover,
                                  width: logoSize,
                                  height: logoSize,
                                  errorBuilder: (context, error, stackTrace) {
                                    return _buildEmptyProfile(logoIconSize);
                                  },
                                ),
                              )
                            : _buildEmptyProfile(logoIconSize),
                      ),
                    ),

                    SizedBox(height: spacingSmall),

                    // Restaurant Name (Dynamic from Firebase)
                    Text(
                      restaurantName.isNotEmpty
                          ? restaurantName
                          : "Restaurant Name",
                      style: TextStyle(
                        fontSize: restaurantNameSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: spacingSmall),

                    // Status and Rating Row
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: spacingSmall,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: spacingSmall,
                            vertical: spacingSmall - 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green.shade200,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            holidayMode ? "Closed" : "Open",
                            style: TextStyle(
                              color: holidayMode
                                  ? Colors.red
                                  : Colors.green.shade800,
                              fontWeight: FontWeight.w600,
                              fontSize: infoTextSize - 2,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.star,
                                color: Colors.orange, size: infoTextSize),
                            const SizedBox(width: 4),
                            Text(
                              "$rating ($reviews reviews)",
                              style: TextStyle(
                                color: Colors.deepOrange,
                                fontWeight: FontWeight.w600,
                                fontSize: infoTextSize,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(height: spacingLarge),

                    // Info Card (Editable with pen icon)
                    Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: isSmallScreen ? 12 : 20),
                      padding: EdgeInsets.all(isSmallScreen ? 14 : 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Store Information",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: sectionTitleSize,
                            ),
                          ),
                          SizedBox(height: spacingMedium),
                          _editableItem(
                            Icons.location_on,
                            "Address",
                            address.isNotEmpty ? address : "Not provided",
                            () => _showEditDialog("Edit Address", "address",
                                address, "Address updated!"),
                            isSmallScreen,
                            infoTextSize,
                          ),
                          _editableItem(
                            Icons.phone,
                            "Phone",
                            phone.isNotEmpty ? phone : "Not provided",
                            () => _showEditDialog(
                                "Edit Phone", "phone", phone, "Phone updated!"),
                            isSmallScreen,
                            infoTextSize,
                          ),
                          _editableItem(
                            Icons.access_time,
                            "Timing",
                            timing,
                            () => _showEditDialog("Edit Timing", "timing",
                                timing, "Timing updated!"),
                            isSmallScreen,
                            infoTextSize,
                          ),
                          _editableItem(
                            Icons.restaurant,
                            "Cuisine",
                            cuisine.isNotEmpty ? cuisine : "Not provided",
                            () => _showEditDialog("Edit Cuisine", "cuisine",
                                cuisine, "Cuisine updated!"),
                            isSmallScreen,
                            infoTextSize,
                            isLast: true,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: spacingMedium),

                    // Earnings Section
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: isSmallScreen ? 12 : 20),
                      child: Row(
                        children: [
                          Expanded(
                            child: _earningCard(
                              "Today's Earnings",
                              "৳$todayEarning",
                              "$todayOrders orders",
                              Colors.orange.shade100,
                              isSmallScreen,
                              earningAmountSize,
                              infoTextSize,
                            ),
                          ),
                          SizedBox(width: isSmallScreen ? 10 : 15),
                          Expanded(
                            child: _earningCard(
                              "This Week",
                              "৳$weekEarning",
                              "$weekOrders orders",
                              Colors.green.shade100,
                              isSmallScreen,
                              earningAmountSize,
                              infoTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: spacingLarge),

                    // Operation Settings
                    Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: isSmallScreen ? 12 : 20),
                      padding: EdgeInsets.all(isSmallScreen ? 14 : 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.flash_on, size: infoTextSize + 4),
                              SizedBox(width: isSmallScreen ? 8 : 10),
                              Expanded(
                                child: Text(
                                  "Auto Accept Orders",
                                  style: TextStyle(fontSize: infoTextSize),
                                ),
                              ),
                              Switch(
                                value: autoAccept,
                                onChanged: (value) {
                                  setState(() {
                                    autoAccept = value;
                                  });
                                  _showSnackBar(
                                      context,
                                      autoAccept
                                          ? "Auto Accept Orders: ON"
                                          : "Auto Accept Orders: OFF");
                                },
                                activeColor: Colors.green,
                              ),
                            ],
                          ),
                          const Divider(),
                          Row(
                            children: [
                              Icon(Icons.timer, size: infoTextSize + 4),
                              SizedBox(width: isSmallScreen ? 8 : 10),
                              Expanded(
                                child: Text(
                                  "Preparation Time",
                                  style: TextStyle(fontSize: infoTextSize),
                                ),
                              ),
                              Text(
                                "$preparationTime minutes",
                                style: TextStyle(fontSize: infoTextSize),
                              ),
                              SizedBox(width: isSmallScreen ? 4 : 6),
                              GestureDetector(
                                onTap: () {
                                  _showEditDialog(
                                      "Edit Preparation Time",
                                      "preparationTime",
                                      preparationTime,
                                      "Preparation time updated!");
                                },
                                child: Icon(Icons.chevron_right,
                                    size: infoTextSize + 2),
                              ),
                            ],
                          ),
                          const Divider(),
                          Row(
                            children: [
                              Icon(Icons.calendar_month,
                                  size: infoTextSize + 4),
                              SizedBox(width: isSmallScreen ? 8 : 10),
                              Expanded(
                                child: Text(
                                  "Holiday Mode",
                                  style: TextStyle(fontSize: infoTextSize),
                                ),
                              ),
                              Switch(
                                value: holidayMode,
                                onChanged: (value) {
                                  setState(() {
                                    holidayMode = value;
                                  });
                                  _showSnackBar(
                                      context,
                                      holidayMode
                                          ? "Holiday Mode: ON (Store Closed)"
                                          : "Holiday Mode: OFF (Store Open)");
                                },
                                activeColor: Colors.green,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: spacingMedium),

                    // Menu Tiles
                    _menuTile(Icons.account_balance, "Bank Account Details",
                        isSmallScreen, infoTextSize),
                    _menuTile(Icons.history, "Payout History", isSmallScreen,
                        infoTextSize),
                    _menuTile(Icons.help_outline, "Help & Support",
                        isSmallScreen, infoTextSize),
                    SizedBox(height: spacingLarge * 1.5),

                    // Logout Button
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: spacingMedium),
                      child: SizedBox(
                        width: double.infinity,
                        height: buttonHeight,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            _showLogoutDialog(context);
                          },
                          icon: Icon(Icons.logout,
                              color: Colors.red, size: buttonFontSize),
                          label: Text(
                            "Logout",
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: buttonFontSize,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            side:
                                const BorderSide(color: Colors.red, width: 1.5),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: spacingMedium),

                    Text(
                      "CampusEats Vendor v1.0.0",
                      style: TextStyle(
                          color: Colors.grey, fontSize: infoTextSize - 2),
                    ),
                    SizedBox(height: spacingLarge),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildEmptyProfile(double logoIconSize) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add_a_photo,
              size: logoIconSize - 10, color: Colors.green[800]),
          const SizedBox(height: 4),
          Text(
            "Tap to add\nprofile photo",
            textAlign: TextAlign.center,
            style:
                TextStyle(fontSize: logoIconSize / 4, color: Colors.green[800]),
          ),
        ],
      ),
    );
  }

  Widget _editableItem(IconData icon, String label, String value,
      VoidCallback onEdit, bool isSmallScreen, double infoTextSize,
      {bool isLast = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 18),
      child: Row(
        children: [
          Icon(icon, color: Colors.green, size: infoTextSize + 2),
          SizedBox(width: isSmallScreen ? 10 : 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        fontSize: infoTextSize - 2, color: Colors.grey)),
                Text(value, style: TextStyle(fontSize: infoTextSize)),
              ],
            ),
          ),
          GestureDetector(
            onTap: onEdit,
            child: Icon(Icons.edit, color: Colors.green, size: infoTextSize),
          ),
        ],
      ),
    );
  }

  Widget _earningCard(String title, String amount, String orders, Color color,
      bool isSmallScreen, double earningAmountSize, double infoTextSize) {
    return GestureDetector(
      onTap: () {
        _showSnackBar(context, "$title - Coming Soon");
      },
      child: Container(
        padding: EdgeInsets.all(isSmallScreen ? 14 : 18),
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(20)),
        child: Column(
          children: [
            Text(title, style: TextStyle(fontSize: infoTextSize)),
            SizedBox(height: isSmallScreen ? 6 : 10),
            Text(amount,
                style: TextStyle(
                    fontSize: earningAmountSize, fontWeight: FontWeight.bold)),
            Text(orders, style: TextStyle(fontSize: infoTextSize - 2)),
          ],
        ),
      ),
    );
  }

  Widget _menuTile(
      IconData icon, String title, bool isSmallScreen, double infoTextSize) {
    return GestureDetector(
      onTap: () {
        _showSnackBar(context, "$title - Coming Soon");
      },
      child: Container(
        margin: EdgeInsets.symmetric(
            horizontal: isSmallScreen ? 12 : 20,
            vertical: isSmallScreen ? 6 : 8),
        padding: EdgeInsets.all(isSmallScreen ? 14 : 20),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(18)),
        child: Row(
          children: [
            Icon(icon, size: infoTextSize + 4),
            SizedBox(width: isSmallScreen ? 10 : 15),
            Expanded(
                child:
                    Text(title, style: TextStyle(fontSize: infoTextSize + 2))),
            Icon(Icons.chevron_right, size: infoTextSize + 2),
          ],
        ),
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(message),
            backgroundColor: Colors.green[800],
            duration: const Duration(seconds: 2)),
      );
    }
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () {
                if (mounted) Navigator.pop(dialogContext);
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                if (mounted) Navigator.pop(dialogContext);
                await _auth.signOut();
                if (mounted) {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                      '/login', (Route<dynamic> route) => false);
                }
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text("Logout"),
            ),
          ],
        );
      },
    );
  }
}
