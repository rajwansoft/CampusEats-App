import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DeliveryProfileTab extends StatefulWidget {
  const DeliveryProfileTab({super.key});

  @override
  State<DeliveryProfileTab> createState() => _DeliveryProfileTabState();
}

class _DeliveryProfileTabState extends State<DeliveryProfileTab> {
  bool available = true;
  bool notifications = true;
  bool isLoading = true;

  // Dynamic user data
  String userName = "";
  String userEmail = "";
  String userPhone = "";
  String userUniversity = "";
  String userId = "";
  String studentId = "";
  String department = "";
  String residenceHall = "";
  String? profileImageUrl;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    if (!mounted) return;

    setState(() {
      isLoading = true;
    });

    try {
      User? currentUser = _auth.currentUser;

      if (currentUser != null) {
        userId = currentUser.uid;

        DocumentSnapshot userDoc =
            await _firestore.collection('users').doc(currentUser.uid).get();

        if (userDoc.exists && mounted) {
          final data = userDoc.data() as Map<String, dynamic>;

          setState(() {
            userName = data['fullName'] ??
                data['name'] ??
                currentUser.displayName ??
                "Delivery Partner";
            userEmail = data['email'] ?? currentUser.email ?? "";
            userPhone = data['phone'] ?? data['phoneNumber'] ?? "";
            userUniversity =
                data['varsityName'] ?? data['university'] ?? "University";
            studentId =
                data['studentId'] ?? data['studentID'] ?? "Not provided";
            department = data['department'] ?? "Not provided";
            residenceHall =
                data['residenceHall'] ?? data['address'] ?? "Not provided";
            profileImageUrl = data['profileImageUrl'] ?? currentUser.photoURL;
            isLoading = false;
          });
        } else if (mounted) {
          setState(() {
            userName = currentUser.displayName ?? "Delivery Partner";
            userEmail = currentUser.email ?? "";
            userPhone = "";
            userUniversity = "University";
            isLoading = false;
          });
        }
      } else if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      print("Error loading user data: $e");
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1200;

    // Responsive Dimensions
    final profileSize = isSmallScreen ? 90.0 : (isTablet ? 100.0 : 110.0);
    final profileRadius = isSmallScreen ? 20.0 : (isTablet ? 24.0 : 28.0);
    final cameraIconSize = isSmallScreen ? 28.0 : (isTablet ? 32.0 : 36.0);
    final cameraIconInner = isSmallScreen ? 14.0 : (isTablet ? 16.0 : 18.0);
    final userNameSize = isSmallScreen ? 24.0 : (isTablet ? 28.0 : 32.0);
    final infoTextSize = isSmallScreen ? 12.0 : (isTablet ? 14.0 : 16.0);
    final badgeFontSize = isSmallScreen ? 10.0 : (isTablet ? 11.0 : 12.0);
    final sectionTitleSize = isSmallScreen ? 18.0 : (isTablet ? 22.0 : 24.0);
    final statValueSize = isSmallScreen ? 22.0 : (isTablet ? 26.0 : 28.0);
    final statTitleSize = isSmallScreen ? 10.0 : (isTablet ? 12.0 : 14.0);
    final balanceSize = isSmallScreen ? 32.0 : (isTablet ? 38.0 : 42.0);
    final buttonHeight = isSmallScreen ? 48.0 : (isTablet ? 52.0 : 55.0);
    final buttonFontSize = isSmallScreen ? 14.0 : (isTablet ? 16.0 : 18.0);
    final padding = isSmallScreen ? 12.0 : (isTablet ? 14.0 : 16.0);
    final spacingSmall = isSmallScreen ? 8.0 : (isTablet ? 10.0 : 12.0);
    final spacingMedium = isSmallScreen ? 16.0 : (isTablet ? 18.0 : 20.0);
    final spacingLarge = isSmallScreen ? 20.0 : (isTablet ? 24.0 : 28.0);

    const primaryGreen = Color(0xff0B7A3D);

    return Scaffold(
      backgroundColor: const Color(0xffF6F6F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false, // ✅ Back button সরানো হয়েছে
        title: Text(
          "My Profile",
          style: TextStyle(
            color: primaryGreen,
            fontWeight: FontWeight.bold,
            fontSize: isSmallScreen ? 20 : 22,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              _showSnackBar(context, "Settings - Coming Soon");
            },
            child: Padding(
              padding: EdgeInsets.only(right: padding),
              child: Icon(
                Icons.settings_outlined,
                color: Colors.black,
                size: isSmallScreen ? 22 : 24,
              ),
            ),
          ),
        ],
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: primaryGreen,
              ),
            )
          : SingleChildScrollView(
              padding: EdgeInsets.all(padding),
              child: Column(
                children: [
                  // PROFILE IMAGE - Square with rounded corners
                  Stack(
                    children: [
                      Container(
                        height: profileSize,
                        width: profileSize,
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(profileRadius),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(profileRadius),
                          child: profileImageUrl != null &&
                                  profileImageUrl!.isNotEmpty
                              ? Image.network(
                                  profileImageUrl!,
                                  fit: BoxFit.cover,
                                  width: profileSize,
                                  height: profileSize,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: Colors.green.shade100,
                                      child: Icon(
                                        Icons.person,
                                        size: profileSize * 0.5,
                                        color: Colors.white,
                                      ),
                                    );
                                  },
                                )
                              : Container(
                                  color: Colors.green.shade100,
                                  child: Icon(
                                    Icons.person,
                                    size: profileSize * 0.5,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () {
                            _showSnackBar(
                                context, "Change Photo - Coming Soon");
                          },
                          child: Container(
                            height: cameraIconSize,
                            width: cameraIconSize,
                            decoration: BoxDecoration(
                              color: primaryGreen,
                              borderRadius:
                                  BorderRadius.circular(cameraIconSize / 2),
                              border: Border.all(
                                color: Colors.white,
                                width: 2,
                              ),
                            ),
                            child: Icon(
                              Icons.camera_alt,
                              color: Colors.white,
                              size: cameraIconInner,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: spacingSmall),

                  // Name
                  Text(
                    userName.isNotEmpty ? userName : "Delivery Partner",
                    style: TextStyle(
                      fontSize: userNameSize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: spacingSmall),

                  // Badges Row
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: spacingSmall,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: spacingSmall,
                          vertical: spacingSmall - 3,
                        ),
                        decoration: BoxDecoration(
                          color: primaryGreen,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "Delivery Partner",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: badgeFontSize,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: spacingSmall,
                          vertical: spacingSmall - 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.verified,
                              size: badgeFontSize + 2,
                              color: primaryGreen,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "Verified Student",
                              style: TextStyle(
                                color: primaryGreen,
                                fontSize: badgeFontSize,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: spacingSmall),

                  Text(
                    userUniversity.isNotEmpty ? userUniversity : "University",
                    style:
                        TextStyle(color: Colors.grey, fontSize: infoTextSize),
                  ),
                  Text(
                    studentId.isNotEmpty
                        ? "ID: $studentId"
                        : "ID: Not provided",
                    style:
                        TextStyle(color: Colors.grey, fontSize: infoTextSize),
                  ),
                  SizedBox(height: spacingMedium),

                  // Stats Row 1
                  Row(
                    children: [
                      Expanded(
                        child: _statCard(
                          "85",
                          "Deliveries",
                          Icons.inventory_2_outlined,
                          primaryGreen,
                          isSmallScreen,
                          statValueSize,
                          statTitleSize,
                        ),
                      ),
                      SizedBox(width: spacingSmall),
                      Expanded(
                        child: _statCard(
                          "৳5,280",
                          "Earnings",
                          Icons.account_balance_wallet_outlined,
                          primaryGreen,
                          isSmallScreen,
                          statValueSize,
                          statTitleSize,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: spacingSmall),

                  // Stats Row 2
                  Row(
                    children: [
                      Expanded(
                        child: _statCard(
                          "4.8",
                          "Avg. Rating",
                          Icons.star,
                          primaryGreen,
                          isSmallScreen,
                          statValueSize,
                          statTitleSize,
                        ),
                      ),
                      SizedBox(width: spacingSmall),
                      Expanded(
                        child: _statCard(
                          "98%",
                          "Success",
                          Icons.check_circle_outline,
                          primaryGreen,
                          isSmallScreen,
                          statValueSize,
                          statTitleSize,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: spacingMedium),

                  // Verification Card
                  GestureDetector(
                    onTap: () {
                      _showSnackBar(context, "Student Verification Details");
                    },
                    child: Container(
                      padding: EdgeInsets.all(spacingMedium),
                      decoration: BoxDecoration(
                        color: const Color(0xffD8F3EA),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: isSmallScreen ? 20 : 24,
                            child: Icon(
                              Icons.shield,
                              color: primaryGreen,
                              size: isSmallScreen ? 20 : 24,
                            ),
                          ),
                          SizedBox(width: spacingSmall),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Student Verification Complete",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: isSmallScreen ? 14 : 18,
                                  ),
                                ),
                                Text(
                                  "Your student ID has been verified.",
                                  style: TextStyle(fontSize: infoTextSize),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: spacingLarge),

                  // Personal Information Section
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Personal Information",
                      style: TextStyle(
                        fontSize: sectionTitleSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: spacingMedium),

                  Container(
                    padding: EdgeInsets.all(spacingMedium),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      children: [
                        _infoTile(
                          Icons.person_outline,
                          "FULL NAME",
                          userName.isNotEmpty ? userName : "Not provided",
                          isSmallScreen,
                        ),
                        _infoTile(
                          Icons.email_outlined,
                          "EMAIL",
                          userEmail.isNotEmpty ? userEmail : "Not provided",
                          isSmallScreen,
                        ),
                        _infoTile(
                          Icons.phone_outlined,
                          "PHONE NUMBER",
                          userPhone.isNotEmpty ? userPhone : "Not provided",
                          isSmallScreen,
                        ),
                        _infoTile(
                          Icons.badge_outlined,
                          "STUDENT ID",
                          studentId.isNotEmpty ? studentId : "Not provided",
                          isSmallScreen,
                        ),
                        _infoTile(
                          Icons.account_balance_outlined,
                          "DEPARTMENT",
                          department.isNotEmpty ? department : "Not provided",
                          isSmallScreen,
                        ),
                        _infoTile(
                          Icons.apartment_outlined,
                          "RESIDENCE HALL",
                          residenceHall.isNotEmpty
                              ? residenceHall
                              : "Not provided",
                          isSmallScreen,
                          isLast: true,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: spacingLarge),

                  // Delivery Settings Section
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Delivery Settings",
                      style: TextStyle(
                        fontSize: sectionTitleSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: spacingMedium),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                    ),
                    child: Column(
                      children: [
                        SwitchListTile(
                          value: available,
                          activeColor: primaryGreen,
                          title: Text(
                            "Available for Deliveries",
                            style: TextStyle(fontSize: infoTextSize),
                          ),
                          secondary: Icon(
                            Icons.wifi_tethering,
                            size: isSmallScreen ? 20 : 24,
                          ),
                          onChanged: (value) {
                            setState(() {
                              available = value;
                            });
                            _showSnackBar(
                                context,
                                available
                                    ? "Available for Deliveries: ON"
                                    : "Available for Deliveries: OFF");
                          },
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: Icon(Icons.pedal_bike,
                              size: isSmallScreen ? 20 : 24),
                          title: Text(
                            "Delivery Mode",
                            style: TextStyle(fontSize: infoTextSize),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Bicycle",
                                style: TextStyle(
                                  color: primaryGreen,
                                  fontWeight: FontWeight.bold,
                                  fontSize: infoTextSize,
                                ),
                              ),
                              SizedBox(width: spacingSmall - 4),
                              Icon(
                                Icons.chevron_right,
                                color: primaryGreen,
                                size: isSmallScreen ? 18 : 20,
                              ),
                            ],
                          ),
                          onTap: () {
                            _showSnackBar(
                                context, "Change Delivery Mode - Coming Soon");
                          },
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: Icon(Icons.map_outlined,
                              size: isSmallScreen ? 20 : 24),
                          title: Text(
                            "Max Distance",
                            style: TextStyle(fontSize: infoTextSize),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "2 km",
                                style: TextStyle(
                                  color: primaryGreen,
                                  fontWeight: FontWeight.bold,
                                  fontSize: infoTextSize,
                                ),
                              ),
                              SizedBox(width: spacingSmall - 4),
                              Icon(
                                Icons.chevron_right,
                                color: primaryGreen,
                                size: isSmallScreen ? 18 : 20,
                              ),
                            ],
                          ),
                          onTap: () {
                            _showSnackBar(
                                context, "Change Max Distance - Coming Soon");
                          },
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          value: notifications,
                          activeColor: primaryGreen,
                          title: Text(
                            "Push Notifications",
                            style: TextStyle(fontSize: infoTextSize),
                          ),
                          secondary: Icon(
                            Icons.notifications_none,
                            size: isSmallScreen ? 20 : 24,
                          ),
                          onChanged: (value) {
                            setState(() {
                              notifications = value;
                            });
                            _showSnackBar(
                                context,
                                notifications
                                    ? "Notifications: ON"
                                    : "Notifications: OFF");
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: spacingLarge),

                  // Earnings & Payment Section
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Earnings & Payment",
                      style: TextStyle(
                        fontSize: sectionTitleSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: spacingMedium),

                  Container(
                    padding: EdgeInsets.all(spacingMedium),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Current Balance",
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                  SizedBox(height: spacingSmall - 4),
                                  Text(
                                    "৳1,250",
                                    style: TextStyle(
                                      fontSize: balanceSize,
                                      color: primaryGreen,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                const Text(
                                  "Min. Withdrawal",
                                  style: TextStyle(color: Colors.grey),
                                ),
                                SizedBox(height: spacingSmall - 4),
                                Text(
                                  "৳500",
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 18 : 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: spacingMedium),
                        GestureDetector(
                          onTap: () {
                            _showSnackBar(
                                context, "Change Payment Method - Coming Soon");
                          },
                          child: Container(
                            padding: EdgeInsets.all(spacingSmall),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey.shade300,
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: isSmallScreen ? 16 : 20,
                                  backgroundColor: Colors.pink,
                                  child: Text(
                                    "bK",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: isSmallScreen ? 12 : 14,
                                    ),
                                  ),
                                ),
                                SizedBox(width: spacingSmall),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "017XXXXXXXX",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: infoTextSize,
                                        ),
                                      ),
                                      Text(
                                        "Primary Method",
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: infoTextSize - 2,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  "Change",
                                  style: TextStyle(
                                    color: primaryGreen,
                                    fontWeight: FontWeight.bold,
                                    fontSize: infoTextSize,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: spacingMedium),
                        SizedBox(
                          width: double.infinity,
                          height: buttonHeight,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              _showSnackBar(
                                  context, "Withdraw Earnings - Coming Soon");
                            },
                            icon: Icon(Icons.account_balance_wallet,
                                size: buttonFontSize + 2),
                            label: Text(
                              "Withdraw Earnings",
                              style: TextStyle(
                                fontSize: buttonFontSize,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryGreen,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: spacingLarge),

                  // Help & Support
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(Icons.help_outline,
                              size: isSmallScreen ? 20 : 24),
                          title: Text(
                            "Help & Support",
                            style: TextStyle(fontSize: infoTextSize),
                          ),
                          trailing: Icon(Icons.chevron_right,
                              size: isSmallScreen ? 18 : 20),
                          onTap: () {
                            _showSnackBar(
                                context, "Help & Support - Coming Soon");
                          },
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: Icon(Icons.gavel_outlined,
                              size: isSmallScreen ? 20 : 24),
                          title: Text(
                            "Terms of Service",
                            style: TextStyle(fontSize: infoTextSize),
                          ),
                          trailing: Icon(Icons.chevron_right,
                              size: isSmallScreen ? 18 : 20),
                          onTap: () {
                            _showSnackBar(context, "Terms of Service");
                          },
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: Icon(Icons.privacy_tip_outlined,
                              size: isSmallScreen ? 20 : 24),
                          title: Text(
                            "Privacy Policy",
                            style: TextStyle(fontSize: infoTextSize),
                          ),
                          trailing: Icon(Icons.chevron_right,
                              size: isSmallScreen ? 18 : 20),
                          onTap: () {
                            _showSnackBar(context, "Privacy Policy");
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: spacingLarge),

                  // Logout Button
                  SizedBox(
                    width: double.infinity,
                    height: buttonHeight,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        _showLogoutDialog(context);
                      },
                      icon: Icon(
                        Icons.logout,
                        color: Colors.red,
                        size: buttonFontSize,
                      ),
                      label: Text(
                        "Logout",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: buttonFontSize,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Colors.red,
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: spacingMedium),
                  Text(
                    "CampusEats Delivery v1.0.0",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: infoTextSize - 2,
                    ),
                  ),
                  SizedBox(height: spacingLarge),
                ],
              ),
            ),
    );
  }

  Widget _statCard(
    String value,
    String title,
    IconData icon,
    Color primaryGreen,
    bool isSmallScreen,
    double statValueSize,
    double statTitleSize,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 14 : 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: isSmallScreen ? 18 : 22,
            backgroundColor: Colors.green.shade50,
            child: Icon(
              icon,
              color: primaryGreen,
              size: isSmallScreen ? 18 : 22,
            ),
          ),
          SizedBox(height: isSmallScreen ? 6 : 10),
          Text(
            value,
            style: TextStyle(
              fontSize: statValueSize,
              color: primaryGreen,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              color: Colors.black54,
              fontSize: statTitleSize,
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoTile(
    IconData icon,
    String label,
    String value,
    bool isSmallScreen, {
    bool isLast = false,
  }) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: Colors.black54,
              size: isSmallScreen ? 20 : 22,
            ),
            SizedBox(width: isSmallScreen ? 10 : 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: isSmallScreen ? 10 : 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: isSmallScreen ? 2 : 3),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: isSmallScreen ? 15 : 17,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (!isLast)
          Padding(
            padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 10 : 12),
            child: Divider(
              color: Colors.grey.shade300,
              height: 1,
            ),
          ),
      ],
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xff0B7A3D),
        duration: const Duration(seconds: 2),
      ),
    );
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
                if (mounted) {
                  Navigator.pop(dialogContext);
                }
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                if (mounted) {
                  Navigator.pop(dialogContext);
                }
                await _auth.signOut();
                if (mounted) {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    '/login',
                    (Route<dynamic> route) => false,
                  );
                }
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text("Logout"),
            ),
          ],
        );
      },
    );
  }
}
