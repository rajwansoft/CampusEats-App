import 'package:flutter/material.dart';

class VendorOrdersTab extends StatefulWidget {
  const VendorOrdersTab({super.key});

  @override
  State<VendorOrdersTab> createState() => _VendorOrdersTabState();
}

class _VendorOrdersTabState extends State<VendorOrdersTab> {
  String selectedTab = "Pending";
  bool isAlertVisible = true;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1200;

    // Responsive Dimensions
    final padding = isSmallScreen ? 12.0 : (isTablet ? 16.0 : 18.0);
    final headerTitleSize = isSmallScreen ? 20.0 : (isTablet ? 22.0 : 24.0);
    final iconSize = isSmallScreen ? 22.0 : (isTablet ? 24.0 : 28.0);
    final alertTitleSize = isSmallScreen ? 14.0 : (isTablet ? 16.0 : 18.0);
    final alertSubtitleSize = isSmallScreen ? 11.0 : (isTablet ? 12.0 : 13.0);
    final summaryTextSize = isSmallScreen ? 12.0 : (isTablet ? 14.0 : 16.0);
    final tabButtonTextSize = isSmallScreen ? 10.0 : (isTablet ? 12.0 : 14.0);
    final cardTitleSize = isSmallScreen ? 16.0 : (isTablet ? 17.0 : 18.0);
    final cardSubtitleSize = isSmallScreen ? 12.0 : (isTablet ? 13.0 : 14.0);
    final amountSize = isSmallScreen ? 16.0 : (isTablet ? 17.0 : 18.0);
    final buttonHeight = isSmallScreen ? 48.0 : (isTablet ? 50.0 : 52.0);
    final buttonFontSize = isSmallScreen ? 14.0 : (isTablet ? 15.0 : 16.0);

    final spacingSmall = isSmallScreen ? 8.0 : (isTablet ? 10.0 : 12.0);
    final spacingMedium = isSmallScreen ? 14.0 : (isTablet ? 16.0 : 18.0);
    final spacingLarge = isSmallScreen ? 20.0 : (isTablet ? 22.0 : 24.0);
    final spacingXLarge = isSmallScreen ? 28.0 : (isTablet ? 32.0 : 36.0);

    const green = Color(0xFF0A7A3B);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HEADER
              Row(
                children: [
                  Text(
                    "Manage Orders",
                    style: TextStyle(
                      fontSize: headerTitleSize,
                      fontWeight: FontWeight.w700,
                      color: green,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      setState(() {});
                    },
                    child: Icon(
                      Icons.refresh,
                      color: green,
                      size: iconSize,
                    ),
                  ),
                  SizedBox(width: spacingMedium),
                  Stack(
                    children: [
                      Icon(
                        Icons.notifications_none,
                        color: green,
                        size: iconSize + 2,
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
                  )
                ],
              ),
              SizedBox(height: spacingLarge),

              /// ALERT CARD
              if (isAlertVisible)
                Container(
                  padding: EdgeInsets.all(spacingMedium),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9E8DE),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.notifications,
                        color: const Color(0xFF915431),
                        size: iconSize,
                      ),
                      SizedBox(width: spacingMedium),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "New Order Received!",
                              style: TextStyle(
                                fontSize: alertTitleSize,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF915431),
                              ),
                            ),
                            SizedBox(height: spacingSmall - 4),
                            Text(
                              "Order #CMP-1043 from Rahim",
                              style: TextStyle(fontSize: alertSubtitleSize),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        "View\nOrder",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: const Color(0xFF915431),
                          fontWeight: FontWeight.w700,
                          fontSize: alertSubtitleSize,
                        ),
                      ),
                      SizedBox(width: spacingMedium),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isAlertVisible = false;
                          });
                        },
                        child: Icon(
                          Icons.close,
                          color: const Color(0xFF9D8A7E),
                          size: iconSize - 4,
                        ),
                      ),
                    ],
                  ),
                ),
              if (isAlertVisible) SizedBox(height: spacingLarge),

              /// SUMMARY CARD
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: spacingMedium,
                  vertical: spacingMedium - 2,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Today: ",
                          style: TextStyle(fontSize: summaryTextSize),
                        ),
                        Text(
                          "12 orders",
                          style: TextStyle(
                            color: green,
                            fontWeight: FontWeight.bold,
                            fontSize: summaryTextSize,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 1,
                      height: spacingMedium + 4,
                      color: Colors.grey.shade300,
                    ),
                    Text(
                      "৳3,450",
                      style: TextStyle(
                        fontSize: summaryTextSize + 2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      width: 1,
                      height: spacingMedium + 4,
                      color: Colors.grey.shade300,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.timer_outlined,
                          color: green,
                          size: summaryTextSize,
                        ),
                        SizedBox(width: spacingSmall - 4),
                        Text(
                          "Avg. 15 min",
                          style: TextStyle(fontSize: summaryTextSize),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: spacingLarge),

              /// FILTER BUTTONS
              Row(
                children: [
                  Expanded(
                    child: _tabButton(
                      text: "All\n(12)",
                      isSelected: selectedTab == "All",
                      onTap: () {
                        setState(() {
                          selectedTab = "All";
                        });
                      },
                      tabButtonTextSize: tabButtonTextSize,
                    ),
                  ),
                  SizedBox(width: spacingSmall),
                  Expanded(
                    flex: 2,
                    child: _tabButton(
                      text: "● Pending (3)",
                      isSelected: selectedTab == "Pending",
                      onTap: () {
                        setState(() {
                          selectedTab = "Pending";
                        });
                      },
                      tabButtonTextSize: tabButtonTextSize,
                    ),
                  ),
                  SizedBox(width: spacingSmall),
                  Expanded(
                    child: _tabButton(
                      text: "Accepted\n(2)",
                      isSelected: selectedTab == "Accepted",
                      onTap: () {
                        setState(() {
                          selectedTab = "Accepted";
                        });
                      },
                      tabButtonTextSize: tabButtonTextSize,
                    ),
                  ),
                ],
              ),
              SizedBox(height: spacingLarge),

              /// PENDING ORDER CARD
              _buildPendingOrderCard(
                green: green,
                cardTitleSize: cardTitleSize,
                cardSubtitleSize: cardSubtitleSize,
                amountSize: amountSize,
                buttonHeight: buttonHeight,
                buttonFontSize: buttonFontSize,
                spacingSmall: spacingSmall,
                spacingMedium: spacingMedium,
                spacingLarge: spacingLarge,
              ),
              SizedBox(height: spacingMedium),

              /// ACCEPTED ORDER CARD
              _buildAcceptedOrderCard(
                green: green,
                cardTitleSize: cardTitleSize,
                cardSubtitleSize: cardSubtitleSize,
                amountSize: amountSize,
                buttonHeight: buttonHeight,
                buttonFontSize: buttonFontSize,
                spacingSmall: spacingSmall,
                spacingMedium: spacingMedium,
                spacingLarge: spacingLarge,
              ),
              SizedBox(height: spacingMedium),

              /// READY FOR PICKUP CARD
              _buildReadyOrderCard(
                green: green,
                cardTitleSize: cardTitleSize,
                cardSubtitleSize: cardSubtitleSize,
                buttonHeight: buttonHeight,
                buttonFontSize: buttonFontSize,
                spacingSmall: spacingSmall,
                spacingMedium: spacingMedium,
              ),

              SizedBox(height: spacingXLarge),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabButton({
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
    required double tabButtonTextSize,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: tabButtonTextSize - 2),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0A7A3B) : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: const Color(0xFFDADADA),
          ),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
              fontSize: tabButtonTextSize,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPendingOrderCard({
    required Color green,
    required double cardTitleSize,
    required double cardSubtitleSize,
    required double amountSize,
    required double buttonHeight,
    required double buttonFontSize,
    required double spacingSmall,
    required double spacingMedium,
    required double spacingLarge,
  }) {
    return Container(
      padding: EdgeInsets.all(spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: const Border(
          left: BorderSide(
            color: Color(0xFFFFC7A7),
            width: 4,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Order #CMP-1042",
                      style: TextStyle(
                        fontSize: cardTitleSize,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: spacingSmall - 4),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: cardSubtitleSize,
                          color: Colors.grey,
                        ),
                        SizedBox(width: spacingSmall - 6),
                        Text(
                          "10 min ago",
                          style: TextStyle(fontSize: cardSubtitleSize),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "৳780",
                    style: TextStyle(
                      color: green,
                      fontSize: amountSize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: spacingSmall - 4),
                  DecoratedBox(
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFC299),
                      borderRadius: BorderRadius.all(
                        Radius.circular(6),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: spacingSmall - 2,
                        vertical: spacingSmall - 6,
                      ),
                      child: Text(
                        "PENDING",
                        style: TextStyle(
                          fontSize: cardSubtitleSize - 2,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
          SizedBox(height: spacingMedium),
          Container(
            padding: EdgeInsets.all(spacingSmall),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F6F6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: cardSubtitleSize + 6,
                  backgroundColor: const Color(0xFFE5E5E5),
                  child: Text(
                    "R",
                    style: TextStyle(
                      color: green,
                      fontWeight: FontWeight.bold,
                      fontSize: cardSubtitleSize,
                    ),
                  ),
                ),
                SizedBox(width: spacingSmall),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Rahim Uddin (Student)",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: cardSubtitleSize,
                        ),
                      ),
                      SizedBox(height: spacingSmall - 6),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: cardSubtitleSize,
                            color: Colors.grey,
                          ),
                          SizedBox(width: spacingSmall - 6),
                          Text(
                            "Shaheed Hall",
                            style: TextStyle(fontSize: cardSubtitleSize - 2),
                          ),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: spacingMedium),
          Divider(
            color: Colors.grey.shade300,
          ),
          SizedBox(height: spacingSmall),
          Text(
            "ITEMS",
            style: TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.w600,
              fontSize: cardSubtitleSize - 2,
            ),
          ),
          SizedBox(height: spacingSmall),
          Wrap(
            spacing: spacingSmall,
            children: [
              _itemChip("2x Chicken Biryani", cardSubtitleSize),
              _itemChip("1x Cold Drink", cardSubtitleSize),
            ],
          ),
          SizedBox(height: spacingLarge),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    _showSnackBar("Order Rejected");
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: Colors.red,
                    ),
                    minimumSize: Size(0, buttonHeight),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    "Reject",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: buttonFontSize,
                    ),
                  ),
                ),
              ),
              SizedBox(width: spacingMedium),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    _showSnackBar("Order Accepted");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: green,
                    minimumSize: Size(0, buttonHeight),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    "Accept Order",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: buttonFontSize,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAcceptedOrderCard({
    required Color green,
    required double cardTitleSize,
    required double cardSubtitleSize,
    required double amountSize,
    required double buttonHeight,
    required double buttonFontSize,
    required double spacingSmall,
    required double spacingMedium,
    required double spacingLarge,
  }) {
    return Container(
      padding: EdgeInsets.all(spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: const Border(
          left: BorderSide(
            color: Color(0xFF7BE1C6),
            width: 4,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "Order #CMP-1039",
                  style: TextStyle(
                    fontSize: cardTitleSize,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: spacingSmall,
                  vertical: spacingSmall - 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF8EE5C7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "PREPARING",
                  style: TextStyle(fontSize: cardSubtitleSize - 2),
                ),
              ),
            ],
          ),
          SizedBox(height: spacingSmall - 4),
          Text(
            "Accepted 25 min ago",
            style: TextStyle(
              color: Colors.black54,
              fontSize: cardSubtitleSize - 2,
            ),
          ),
          SizedBox(height: spacingMedium),
          Container(
            padding: EdgeInsets.all(spacingSmall),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F6F6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: Text(
                        "Item",
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: cardSubtitleSize - 2,
                        ),
                      ),
                    ),
                    Text(
                      "Qty",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: cardSubtitleSize - 2,
                      ),
                    ),
                  ],
                ),
                Divider(),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Mutton Kacchi Biryani",
                        style: TextStyle(fontSize: cardSubtitleSize),
                      ),
                    ),
                    Text(
                      "2",
                      style: TextStyle(fontSize: cardSubtitleSize),
                    ),
                  ],
                ),
                SizedBox(height: spacingMedium),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Borhani (Glass)",
                        style: TextStyle(fontSize: cardSubtitleSize),
                      ),
                    ),
                    Text(
                      "2",
                      style: TextStyle(fontSize: cardSubtitleSize),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: spacingMedium),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(spacingSmall),
            decoration: BoxDecoration(
              border: Border.all(
                color: const Color(0xFFFFCBAA),
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.notes, size: cardSubtitleSize),
                    SizedBox(width: spacingSmall - 4),
                    Text(
                      "Special Instructions",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: cardSubtitleSize,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: spacingSmall),
                Text(
                  "\"Extra spicy, less oil.\"",
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    fontSize: cardSubtitleSize - 2,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: spacingMedium),
          Row(
            children: [
              Icon(
                Icons.phone,
                color: green,
                size: cardSubtitleSize + 2,
              ),
              SizedBox(width: spacingSmall),
              Expanded(
                child: Text(
                  "+880 1712-345678",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: cardSubtitleSize,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: () {
                  _showSnackBar("Chat feature coming soon");
                },
                icon: Icon(
                  Icons.chat_bubble_outline,
                  color: green,
                  size: cardSubtitleSize,
                ),
                label: Text(
                  "Chat",
                  style: TextStyle(
                    color: green,
                    fontSize: cardSubtitleSize - 2,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: spacingMedium),
          SizedBox(
            width: double.infinity,
            height: buttonHeight,
            child: ElevatedButton(
              onPressed: () {
                _showSnackBar("Order marked as Ready");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00795C),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                "Mark as Ready",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: buttonFontSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReadyOrderCard({
    required Color green,
    required double cardTitleSize,
    required double cardSubtitleSize,
    required double buttonHeight,
    required double buttonFontSize,
    required double spacingSmall,
    required double spacingMedium,
  }) {
    return Container(
      padding: EdgeInsets.all(spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: const Border(
          left: BorderSide(
            color: Color(0xFFB67B58),
            width: 4,
          ),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: cardSubtitleSize + 8,
                backgroundColor: const Color(0xFFF6D9CB),
                child: Icon(
                  Icons.check_circle,
                  color: const Color(0xFF9C6A4C),
                  size: cardSubtitleSize + 2,
                ),
              ),
              SizedBox(width: spacingSmall),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Order #CMP-1035",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: cardTitleSize,
                      ),
                    ),
                    SizedBox(height: spacingSmall - 6),
                    Text(
                      "Ready for Pickup",
                      style: TextStyle(fontSize: cardSubtitleSize - 2),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  _showSnackBar("Order Details");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE9ECE8),
                ),
                child: Text(
                  "Details",
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: cardSubtitleSize - 2,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: spacingMedium),
          Divider(
            color: Colors.grey.shade300,
          ),
          SizedBox(height: spacingSmall),
          Row(
            children: [
              CircleAvatar(
                radius: cardSubtitleSize + 8,
                backgroundColor: const Color(0xFFE5E5E5),
                child: Icon(
                  Icons.delivery_dining,
                  color: green,
                  size: cardSubtitleSize + 2,
                ),
              ),
              SizedBox(width: spacingSmall),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Delivery",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: cardSubtitleSize - 2,
                      ),
                    ),
                    Text(
                      "Rahim (assigned)",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: cardSubtitleSize,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  _showSnackBar("Track delivery");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8EE5A9),
                ),
                icon: Icon(
                  Icons.navigation,
                  color: green,
                  size: cardSubtitleSize,
                ),
                label: Text(
                  "Track",
                  style: TextStyle(
                    color: green,
                    fontSize: cardSubtitleSize - 2,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _itemChip(String text, double cardSubtitleSize) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: cardSubtitleSize,
        vertical: cardSubtitleSize - 4,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F1F1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: cardSubtitleSize - 2),
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF0A7A3B),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
