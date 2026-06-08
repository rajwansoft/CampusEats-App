import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class VendorDashboardTab extends StatefulWidget {
  const VendorDashboardTab({super.key});

  @override
  State<VendorDashboardTab> createState() => _VendorDashboardTabState();
}

class _VendorDashboardTabState extends State<VendorDashboardTab> {
  bool storeOpen = true;
  String selectedFilter = "All Orders";
  bool isLoading = true;

  // Dynamic data from Firebase
  String vendorName = "";
  String todayOrders = "0";
  String todayEarnings = "0";
  String rating = "0";
  String reviews = "0";
  int pendingOrdersCount = 0;
  List<Map<String, dynamic>> ordersList = [];
  String vendorId = "";

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    _loadVendorData();
    _loadOrders();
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
            // Restaurant name will be the user's name from account creation
            vendorName = data['restaurantName'] ??
                data['fullName'] ??
                currentUser.displayName ??
                "Restaurant";
            todayOrders = data['todayOrders']?.toString() ?? "0";
            todayEarnings = data['todayEarning']?.toString() ?? "0";
            rating = data['rating']?.toString() ?? "0";
            reviews = data['reviews']?.toString() ?? "0";
            storeOpen = data['storeOpen'] ?? true;
            isLoading = false;
          });
        } else {
          // If no vendor data, get from users collection or Auth
          DocumentSnapshot userDoc =
              await _firestore.collection('users').doc(currentUser.uid).get();

          if (userDoc.exists && mounted) {
            final data = userDoc.data() as Map<String, dynamic>;
            setState(() {
              vendorName = data['fullName'] ??
                  data['name'] ??
                  currentUser.displayName ??
                  "Restaurant";
              isLoading = false;
            });
          } else if (mounted) {
            setState(() {
              vendorName = currentUser.displayName ?? "Restaurant";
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

  Future<void> _loadOrders() async {
    try {
      QuerySnapshot ordersSnapshot = await _firestore
          .collection('orders')
          .where('vendorId', isEqualTo: vendorId)
          .orderBy('createdAt', descending: true)
          .limit(10)
          .get();

      if (mounted) {
        List<Map<String, dynamic>> tempOrders = [];
        int pending = 0;

        for (var doc in ordersSnapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          tempOrders.add({
            'id': doc.id,
            'orderId': data['orderId'] ?? '#${doc.id.substring(0, 6)}',
            'amount': data['totalAmount']?.toString() ?? "0",
            'customerName': data['customerName'] ?? "Customer",
            'address': data['deliveryAddress'] ?? "No address",
            'items': data['items'] ?? [],
            'status': data['status'] ?? "Pending",
          });

          if (data['status'] == "Pending") {
            pending++;
          }
        }

        setState(() {
          ordersList = tempOrders;
          pendingOrdersCount = pending;
        });
      }
    } catch (e) {
      print("Error loading orders: $e");
    }
  }

  Future<void> _updateOrderStatus(String orderId, String newStatus) async {
    try {
      await _firestore.collection('orders').doc(orderId).update({
        'status': newStatus,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      _showSnackBar("Order $newStatus");
      _loadOrders();
      _loadVendorData();
    } catch (e) {
      _showSnackBar("Failed to update order: $e");
    }
  }

  Future<void> _updateStoreStatus(bool value) async {
    setState(() {
      storeOpen = value;
    });

    try {
      await _firestore.collection('vendors').doc(vendorId).set({
        'storeOpen': value,
        'restaurantName': vendorName,
      }, SetOptions(merge: true));
      _showSnackBar(value ? "Store is now OPEN" : "Store is now CLOSED");
    } catch (e) {
      _showSnackBar("Failed to update store status");
    }
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return "Good morning";
    } else if (hour < 17) {
      return "Good afternoon";
    } else {
      return "Good evening";
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1200;

    // Responsive Dimensions
    final headerIconSize = isSmallScreen ? 28.0 : (isTablet ? 32.0 : 36.0);
    final titleSize = isSmallScreen ? 16.0 : (isTablet ? 18.0 : 20.0);
    final subtitleSize = isSmallScreen ? 12.0 : (isTablet ? 14.0 : 16.0);
    final greetingSize = isSmallScreen ? 15.0 : (isTablet ? 17.0 : 19.0);
    final statIconSize = isSmallScreen ? 60.0 : (isTablet ? 70.0 : 80.0);
    final statValueSize = isSmallScreen ? 24.0 : (isTablet ? 28.0 : 32.0);
    final padding = isSmallScreen ? 12.0 : (isTablet ? 16.0 : 18.0);

    // Spacing variables defined properly
    final spacingSmall = isSmallScreen ? 8.0 : (isTablet ? 10.0 : 12.0);
    final spacingMedium = isSmallScreen ? 16.0 : (isTablet ? 18.0 : 20.0);
    final spacingLarge = isSmallScreen ? 24.0 : (isTablet ? 28.0 : 32.0);

    const green = Color(0xFF0B7A39);
    const brown = Color(0xFFA35D34);

    final greeting = _getGreeting();
    // Display name will be the user's account name
    final displayName = vendorName.isNotEmpty ? vendorName : "Restaurant";

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(
                  color: green,
                ),
              )
            : SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: padding,
                  vertical: spacingSmall,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// HEADER
                    Row(
                      children: [
                        Container(
                          width: headerIconSize,
                          height: headerIconSize,
                          decoration: BoxDecoration(
                            color: brown,
                            borderRadius:
                                BorderRadius.circular(headerIconSize / 1.8),
                          ),
                          child: Icon(
                            Icons.fastfood,
                            color: Colors.white,
                            size: headerIconSize / 2,
                          ),
                        ),
                        SizedBox(width: spacingSmall),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "CampusEats",
                                style: TextStyle(
                                  fontSize: titleSize,
                                  fontWeight: FontWeight.w700,
                                  color: green,
                                ),
                              ),
                              Text(
                                "Vendor",
                                style: TextStyle(
                                  fontSize: subtitleSize,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Stack(
                          children: [
                            Icon(
                              Icons.notifications_none_outlined,
                              size: headerIconSize - 4,
                            ),
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                width: spacingSmall - 2,
                                height: spacingSmall - 2,
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(width: spacingSmall),
                        Container(
                          width: headerIconSize + 2,
                          height: headerIconSize + 2,
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(headerIconSize / 1.8),
                            border: Border.all(color: green),
                          ),
                          child: CircleAvatar(
                            radius: headerIconSize / 2,
                            backgroundColor: const Color(0xFFE5E5E5),
                            child: Icon(
                              Icons.store,
                              size: headerIconSize / 1.8,
                              color: green,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: spacingMedium),

                    /// Greeting with dynamic user name (the name user gave during account creation)
                    Text(
                      "$greeting 👋 $displayName",
                      style: TextStyle(
                        fontSize: greetingSize,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: spacingSmall),
                    Text(
                      _getCurrentDate(),
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: subtitleSize - 1,
                      ),
                    ),
                    SizedBox(height: spacingMedium),

                    /// STORE STATUS
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: spacingSmall,
                        vertical: spacingSmall,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEDEDED),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Text(
                            "Store Status:",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: subtitleSize,
                            ),
                          ),
                          const Spacer(),
                          Switch(
                            value: storeOpen,
                            activeColor: green,
                            onChanged: (v) {
                              _updateStoreStatus(v);
                            },
                          ),
                          Text(
                            storeOpen ? "Open" : "Closed",
                            style: TextStyle(
                              color: green,
                              fontWeight: FontWeight.w600,
                              fontSize: subtitleSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: spacingLarge),

                    /// STAT CARD 1
                    _statCard(
                      icon: Icons.receipt_long_outlined,
                      iconBg: const Color(0xFFDDF3E5),
                      title: "Today's Orders",
                      value: todayOrders,
                      growth: "↑12%",
                      statIconSize: statIconSize,
                      statValueSize: statValueSize,
                      subtitleSize: subtitleSize,
                    ),
                    SizedBox(height: spacingMedium),

                    /// STAT CARD 2
                    _statCard(
                      icon: Icons.account_balance_wallet_outlined,
                      iconBg: const Color(0xFFF4E4DB),
                      title: "Today's Earnings",
                      value: "৳$todayEarnings",
                      growth: "↑8%",
                      statIconSize: statIconSize,
                      statValueSize: statValueSize,
                      subtitleSize: subtitleSize,
                    ),
                    SizedBox(height: spacingMedium),

                    /// STAT CARD 3
                    _statCard(
                      icon: Icons.star_border,
                      iconBg: const Color(0xFFFFF0B8),
                      title: "Rating",
                      value: rating,
                      growth: "($reviews reviews)",
                      statIconSize: statIconSize,
                      statValueSize: statValueSize,
                      subtitleSize: subtitleSize,
                    ),
                    SizedBox(height: spacingLarge),

                    /// ADD NEW FOOD BUTTON
                    SizedBox(
                      width: isSmallScreen ? 140 : 160,
                      height: isSmallScreen ? 45 : 50,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          _showSnackBar("Add New Food - Coming Soon");
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: brown,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: Icon(
                          Icons.add_circle_outline,
                          color: Colors.white,
                          size: subtitleSize + 2,
                        ),
                        label: Text(
                          "Add New Food",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: subtitleSize,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: spacingSmall),

                    /// VIEW ALL ORDERS BUTTON
                    GestureDetector(
                      onTap: () {
                        _showSnackBar("View All Orders");
                      },
                      child: Container(
                        width: isSmallScreen ? 135 : 155,
                        height: isSmallScreen ? 34 : 38,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8E8E8),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.list_alt,
                              size: subtitleSize + 2,
                            ),
                            SizedBox(width: spacingSmall),
                            Text(
                              "View All Orders",
                              style: TextStyle(fontSize: subtitleSize),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: spacingSmall),

                    /// EARNINGS REPORT BUTTON
                    GestureDetector(
                      onTap: () {
                        _showSnackBar("Earnings Report - Coming Soon");
                      },
                      child: Container(
                        width: isSmallScreen ? 135 : 155,
                        height: isSmallScreen ? 34 : 38,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8E8E8),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.bar_chart,
                              size: subtitleSize + 2,
                            ),
                            SizedBox(width: spacingSmall),
                            Text(
                              "Earnings Report",
                              style: TextStyle(fontSize: subtitleSize),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: spacingLarge),

                    /// TABS
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedFilter = "All Orders";
                              });
                            },
                            child: Column(
                              children: [
                                Text(
                                  "Orders",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: subtitleSize + 2,
                                    color: selectedFilter == "All Orders"
                                        ? brown
                                        : Colors.grey,
                                  ),
                                ),
                                SizedBox(height: spacingSmall),
                                Container(
                                  height: 3,
                                  color: selectedFilter == "All Orders"
                                      ? brown
                                      : Colors.transparent,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedFilter = "Menu";
                              });
                            },
                            child: Center(
                              child: Text(
                                "Menu Management",
                                style: TextStyle(
                                  fontSize: subtitleSize + 2,
                                  color: selectedFilter == "Menu"
                                      ? brown
                                      : Colors.grey,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: spacingLarge),

                    /// FILTER CHIPS
                    if (selectedFilter != "Menu") ...[
                      Wrap(
                        spacing: spacingSmall,
                        runSpacing: spacingSmall,
                        children: [
                          _filterChip(
                              "All Orders", isSmallScreen, subtitleSize),
                          _filterChip("Pending", isSmallScreen, subtitleSize),
                          _filterChip("Accepted", isSmallScreen, subtitleSize),
                          _filterChip("Ready", isSmallScreen, subtitleSize),
                          _filterChip("Completed", isSmallScreen, subtitleSize),
                        ],
                      ),
                      SizedBox(height: spacingLarge),

                      /// ALERT BOX (New Orders)
                      if (pendingOrdersCount > 0)
                        Container(
                          padding: EdgeInsets.all(spacingMedium),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF4EA),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFFFFD7B5),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.notifications_active_outlined,
                                color: Colors.orange,
                                size: subtitleSize + 6,
                              ),
                              SizedBox(width: spacingSmall),
                              Text(
                                "You have $pendingOrdersCount new orders",
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: subtitleSize,
                                ),
                              ),
                            ],
                          ),
                        ),
                      SizedBox(height: spacingLarge),

                      /// ORDER CARDS
                      if (ordersList.isEmpty)
                        Container(
                          padding: EdgeInsets.all(spacingLarge),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Center(
                            child: Text(
                              "No orders yet",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: subtitleSize,
                              ),
                            ),
                          ),
                        )
                      else
                        ...ordersList.map((order) => Padding(
                              padding: EdgeInsets.only(bottom: spacingMedium),
                              child: _orderCard(
                                orderId: order['orderId'],
                                amount: "৳${order['amount']}",
                                customer: order['customerName'],
                                address: order['address'],
                                items: order['items'],
                                status: order['status'],
                                orderDocId: order['id'],
                                onAccept: () =>
                                    _updateOrderStatus(order['id'], "Accepted"),
                                onReject: () =>
                                    _updateOrderStatus(order['id'], "Rejected"),
                                isSmallScreen: isSmallScreen,
                                subtitleSize: subtitleSize,
                                spacingSmall: spacingSmall,
                                spacingMedium: spacingMedium,
                              ),
                            )),
                    ],

                    /// MENU MANAGEMENT CONTENT
                    if (selectedFilter == "Menu") ...[
                      SizedBox(height: spacingLarge),
                      Container(
                        padding: EdgeInsets.all(spacingLarge),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Center(
                          child: Column(
                            children: [
                              Icon(
                                Icons.restaurant_menu,
                                size: statIconSize - 12,
                                color: Colors.grey,
                              ),
                              SizedBox(height: spacingMedium),
                              Text(
                                "Menu Management",
                                style: TextStyle(
                                  fontSize: subtitleSize + 4,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: spacingSmall),
                              Text(
                                "Your menu items will appear here",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: subtitleSize,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                    SizedBox(height: spacingLarge * 1.5),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _statCard({
    required IconData icon,
    required Color iconBg,
    required String title,
    required String value,
    required String growth,
    required double statIconSize,
    required double statValueSize,
    required double subtitleSize,
  }) {
    return Container(
      padding: EdgeInsets.all(subtitleSize + 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFE8E8E8),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: statIconSize,
            height: statIconSize,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, size: statIconSize / 2),
          ),
          SizedBox(width: subtitleSize),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: subtitleSize,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: statValueSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Text(
            growth,
            style: TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.w600,
              fontSize: subtitleSize,
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String title, bool isSmallScreen, double subtitleSize) {
    final selected = selectedFilter == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = title;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isSmallScreen ? 10 : 14,
          vertical: isSmallScreen ? 6 : 8,
        ),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF0B7A39) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFFE2E2E2),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black,
            fontSize: subtitleSize - 1,
          ),
        ),
      ),
    );
  }

  Widget _orderCard({
    required String orderId,
    required String amount,
    required String customer,
    required String address,
    required List items,
    required String status,
    required String orderDocId,
    required VoidCallback onAccept,
    required VoidCallback onReject,
    required bool isSmallScreen,
    required double subtitleSize,
    required double spacingSmall,
    required double spacingMedium,
  }) {
    final bool isPending = status == "Pending";

    return Container(
      padding: EdgeInsets.all(isSmallScreen ? 14 : 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFE8E8E8),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                orderId,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: subtitleSize,
                ),
              ),
              SizedBox(width: spacingSmall),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: spacingSmall,
                  vertical: spacingSmall - 4,
                ),
                decoration: BoxDecoration(
                  color: status == "Pending"
                      ? const Color(0xFFFFF1C7)
                      : (status == "Accepted"
                          ? const Color(0xFFDDF3E5)
                          : const Color(0xFFE8E8E8)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: subtitleSize - 2,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                amount,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: subtitleSize + 4,
                ),
              ),
            ],
          ),
          SizedBox(height: spacingMedium),
          const Divider(),
          SizedBox(height: spacingSmall),
          Text(
            "CUSTOMER INFO",
            style: TextStyle(
              fontSize: subtitleSize - 2,
              color: Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: spacingSmall),
          Text(
            customer,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: subtitleSize,
            ),
          ),
          SizedBox(height: spacingSmall),
          Text(
            address,
            style: TextStyle(
              color: Colors.black54,
              fontSize: subtitleSize - 1,
            ),
          ),
          SizedBox(height: spacingMedium),
          Text(
            "ORDER ITEMS",
            style: TextStyle(
              fontSize: subtitleSize - 2,
              color: Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: spacingSmall),
          ...items.map((e) => Padding(
                padding: EdgeInsets.only(bottom: spacingSmall - 4),
                child: Text(
                  e is Map ? "${e['quantity']} x ${e['name']}" : e.toString(),
                  style: TextStyle(fontSize: subtitleSize - 1),
                ),
              )),
          SizedBox(height: spacingMedium),
          const Divider(),
          SizedBox(height: spacingMedium),
          if (isPending)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: onAccept,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0B7A39),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      minimumSize: Size(0, isSmallScreen ? 40 : 45),
                    ),
                    child: Text(
                      "Accept Order",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: subtitleSize,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: spacingSmall),
                Expanded(
                  child: OutlinedButton(
                    onPressed: onReject,
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      minimumSize: Size(0, isSmallScreen ? 40 : 45),
                    ),
                    child: Text(
                      "Reject",
                      style: TextStyle(fontSize: subtitleSize),
                    ),
                  ),
                ),
              ],
            )
          else
            Container(
              padding: EdgeInsets.symmetric(vertical: spacingSmall),
              child: Center(
                child: Text(
                  "Order $status",
                  style: TextStyle(
                    color: status == "Accepted" ? Colors.green : Colors.grey,
                    fontWeight: FontWeight.w600,
                    fontSize: subtitleSize,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _getCurrentDate() {
    final DateTime now = DateTime.now();
    return "${_getDayName(now.weekday)}, ${now.day} ${_getMonthName(now.month)} ${now.year}";
  }

  String _getDayName(int weekday) {
    const days = [
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday"
    ];
    return days[weekday - 1];
  }

  String _getMonthName(int month) {
    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    return months[month - 1];
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF0B7A39),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
