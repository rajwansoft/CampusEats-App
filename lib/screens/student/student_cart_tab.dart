import 'package:flutter/material.dart';

class StudentCartTab extends StatefulWidget {
  const StudentCartTab({super.key});

  @override
  State<StudentCartTab> createState() => _StudentCartTabState();
}

class _StudentCartTabState extends State<StudentCartTab> {
  int biryaniQty = 2;
  int drinkQty = 1;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1200;

    // Responsive Dimensions
    final padding = isSmallScreen ? 12.0 : (isTablet ? 16.0 : 20.0);
    final appBarTitleSize = isSmallScreen ? 26.0 : (isTablet ? 30.0 : 34.0);
    final appBarActionSize = isSmallScreen ? 16.0 : (isTablet ? 18.0 : 20.0);
    final addressCardPadding = isSmallScreen ? 14.0 : (isTablet ? 16.0 : 18.0);
    final addressIconSize = isSmallScreen ? 24.0 : (isTablet ? 28.0 : 30.0);
    final addressTitleSize = isSmallScreen ? 10.0 : (isTablet ? 11.0 : 12.0);
    final addressTextSize = isSmallScreen ? 22.0 : (isTablet ? 25.0 : 28.0);
    final changeButtonSize = isSmallScreen ? 16.0 : (isTablet ? 18.0 : 20.0);
    final restaurantNameSize = isSmallScreen ? 22.0 : (isTablet ? 25.0 : 28.0);
    final restaurantInfoSize = isSmallScreen ? 14.0 : (isTablet ? 16.0 : 18.0);
    final itemImageSize = isSmallScreen ? 70.0 : (isTablet ? 80.0 : 90.0);
    final itemTitleSize = isSmallScreen ? 18.0 : (isTablet ? 20.0 : 22.0);
    final itemPriceSize = isSmallScreen ? 20.0 : (isTablet ? 22.0 : 24.0);
    final sectionTitleSize = isSmallScreen ? 20.0 : (isTablet ? 22.0 : 24.0);
    final billTitleSize = isSmallScreen ? 18.0 : (isTablet ? 20.0 : 22.0);
    final totalPaySize = isSmallScreen ? 28.0 : (isTablet ? 32.0 : 34.0);
    final buttonHeight = isSmallScreen ? 50.0 : (isTablet ? 55.0 : 60.0);
    final buttonFontSize = isSmallScreen ? 18.0 : (isTablet ? 20.0 : 22.0);

    final spacingSmall = isSmallScreen ? 8.0 : (isTablet ? 10.0 : 12.0);
    final spacingMedium = isSmallScreen ? 14.0 : (isTablet ? 16.0 : 18.0);
    final spacingLarge = isSmallScreen ? 20.0 : (isTablet ? 24.0 : 28.0);

    final subtotal = (500 * biryaniQty) + (40 * drinkQty);
    const deliveryFee = 30;
    const packagingFee = 10;
    final total = subtotal + deliveryFee + packagingFee;

    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(padding),
        color: Colors.white,
        child: SizedBox(
          height: buttonHeight,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffFF5A1F),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            onPressed: () {
              _showSnackBar(context, "Order Placed Successfully!");
            },
            child: Text(
              "Place Order • ৳$total",
              style: TextStyle(
                fontSize: buttonFontSize,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false, // ✅ Back button removed
        title: Text(
          "My Cart",
          style: TextStyle(
            color: Colors.black,
            fontSize: appBarTitleSize,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              _showClearCartDialog(context);
            },
            child: Padding(
              padding: EdgeInsets.only(right: padding),
              child: Center(
                child: Text(
                  "Clear Cart",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: appBarActionSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Address Card
            Container(
              padding: EdgeInsets.all(addressCardPadding),
              decoration: BoxDecoration(
                color: const Color(0xffFFF6E8),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: Colors.orange.shade100,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    color: const Color(0xff8B4513),
                    size: addressIconSize,
                  ),
                  SizedBox(width: spacingMedium),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "DELIVERING TO:",
                          style: TextStyle(
                            color: const Color(0xff8B4513),
                            letterSpacing: 1,
                            fontWeight: FontWeight.w500,
                            fontSize: addressTitleSize,
                          ),
                        ),
                        SizedBox(height: spacingSmall),
                        Text(
                          "Shaheed Hall, Room 201",
                          style: TextStyle(
                            fontSize: addressTextSize,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      _showSnackBar(context, "Change Address - Coming Soon");
                    },
                    child: Text(
                      "Change",
                      style: TextStyle(
                        color: const Color(0xffFF5A1F),
                        fontSize: changeButtonSize,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: spacingLarge),

            /// Restaurant
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Biryani House",
                        style: TextStyle(
                          fontSize: restaurantNameSize,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: spacingSmall),
                      Row(
                        children: [
                          Icon(Icons.navigation_outlined,
                              size: restaurantInfoSize - 2),
                          SizedBox(width: spacingSmall - 4),
                          Text(
                            "500m from campus",
                            style: TextStyle(fontSize: restaurantInfoSize),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    "https://picsum.photos/100",
                    width: itemImageSize - 20,
                    height: itemImageSize - 20,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: itemImageSize - 20,
                        height: itemImageSize - 20,
                        color: Colors.grey.shade200,
                        child: const Icon(Icons.fastfood, color: Colors.grey),
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: spacingLarge),

            /// Item 1 - Chicken Biryani
            _cartItem(
              title: "Chicken Biryani",
              price: 500,
              qty: biryaniQty,
              veg: false,
              image:
                  "https://images.unsplash.com/photo-1701579231349-8b6b5480bec3?w=500",
              onAdd: () {
                setState(() {
                  biryaniQty++;
                });
              },
              onRemove: () {
                if (biryaniQty > 1) {
                  setState(() {
                    biryaniQty--;
                  });
                }
              },
              onDelete: () {
                _showDeleteItemDialog(context, "Chicken Biryani", () {
                  setState(() {
                    biryaniQty = 0;
                  });
                });
              },
              isSmallScreen: isSmallScreen,
              itemImageSize: itemImageSize,
              itemTitleSize: itemTitleSize,
              itemPriceSize: itemPriceSize,
              spacingSmall: spacingSmall,
            ),
            if (biryaniQty > 0) SizedBox(height: spacingMedium),

            /// Item 2 - Soft Drinks (only show if quantity > 0)
            if (drinkQty > 0)
              _cartItem(
                title: "Soft Drinks",
                price: 40,
                qty: drinkQty,
                veg: true,
                image:
                    "https://images.unsplash.com/photo-1622483767028-3f66f32aef97?w=500",
                onAdd: () {
                  setState(() {
                    drinkQty++;
                  });
                },
                onRemove: () {
                  if (drinkQty > 1) {
                    setState(() {
                      drinkQty--;
                    });
                  }
                },
                onDelete: () {
                  _showDeleteItemDialog(context, "Soft Drinks", () {
                    setState(() {
                      drinkQty = 0;
                    });
                  });
                },
                isSmallScreen: isSmallScreen,
                itemImageSize: itemImageSize,
                itemTitleSize: itemTitleSize,
                itemPriceSize: itemPriceSize,
                spacingSmall: spacingSmall,
              ),
            if (drinkQty > 0) SizedBox(height: spacingMedium),

            /// Empty Cart Message
            if (biryaniQty == 0 && drinkQty == 0)
              Center(
                child: Padding(
                  padding: EdgeInsets.all(spacingLarge * 2),
                  child: Column(
                    children: [
                      Icon(Icons.shopping_cart_outlined,
                          size: itemImageSize + 10, color: Colors.grey),
                      SizedBox(height: spacingMedium),
                      Text(
                        "Your cart is empty",
                        style: TextStyle(
                            fontSize: restaurantNameSize,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: spacingSmall),
                      Text(
                        "Add items from restaurants to get started",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: restaurantInfoSize - 2,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

            if (biryaniQty > 0 || drinkQty > 0) ...[
              SizedBox(height: spacingLarge),

              /// Coupon
              GestureDetector(
                onTap: () {
                  _showSnackBar(context, "Apply Coupon - Coming Soon");
                },
                child: Container(
                  padding: EdgeInsets.all(spacingMedium),
                  decoration: BoxDecoration(
                    color: const Color(0xffEAF8F2),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.teal,
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.local_offer_outlined,
                          color: Colors.teal, size: sectionTitleSize),
                      SizedBox(width: spacingMedium),
                      Expanded(
                        child: Text(
                          "Apply Coupon / Voucher",
                          style: TextStyle(
                            fontSize: sectionTitleSize - 2,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Icon(Icons.chevron_right, size: sectionTitleSize),
                    ],
                  ),
                ),
              ),
              SizedBox(height: spacingLarge),

              Text(
                "Order Notes",
                style: TextStyle(
                  fontSize: sectionTitleSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: spacingMedium),

              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: "e.g. Please make it extra spicy!",
                  hintStyle: TextStyle(fontSize: restaurantInfoSize - 2),
                  filled: true,
                  fillColor: const Color(0xffF0F2F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: EdgeInsets.all(spacingMedium),
                ),
              ),
              SizedBox(height: spacingLarge * 1.5),

              Text(
                "BILL DETAILS",
                style: TextStyle(
                  color: Colors.grey,
                  letterSpacing: 2,
                  fontSize: billTitleSize,
                ),
              ),
              SizedBox(height: spacingLarge),

              _billRow(
                "Subtotal (${biryaniQty + drinkQty} items)",
                "৳$subtotal",
                billTitleSize,
              ),
              _billRow("Delivery fee", "৳30", billTitleSize),
              _billRow("Packaging fee", "৳10", billTitleSize),
              Divider(height: spacingLarge * 1.5),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Total to Pay",
                    style: TextStyle(
                      fontSize: billTitleSize + 2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "৳$total",
                    style: TextStyle(
                      color: const Color(0xffFF5A1F),
                      fontSize: totalPaySize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: spacingLarge),

              Text(
                "Payment Method",
                style: TextStyle(
                  fontSize: sectionTitleSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: spacingMedium),

              GestureDetector(
                onTap: () {
                  _showSnackBar(context, "Cash on Delivery Selected");
                },
                child: Container(
                  padding: EdgeInsets.all(spacingMedium),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.brown,
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.payments_outlined,
                        size: sectionTitleSize + 6,
                        color: Colors.brown,
                      ),
                      SizedBox(width: spacingMedium),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Cash on Delivery",
                              style: TextStyle(
                                fontSize: sectionTitleSize - 2,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Pay with cash when food arrives",
                              style:
                                  TextStyle(fontSize: restaurantInfoSize - 2),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.radio_button_checked,
                        color: Colors.brown,
                        size: sectionTitleSize - 2,
                      ),
                    ],
                  ),
                ),
              ),
            ],
            SizedBox(height: spacingLarge * 3),
          ],
        ),
      ),
    );
  }

  Widget _billRow(String title, String value, double billTitleSize) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: billTitleSize - 2),
          ),
          Text(
            value,
            style: TextStyle(fontSize: billTitleSize - 2),
          ),
        ],
      ),
    );
  }

  Widget _cartItem({
    required String title,
    required int price,
    required int qty,
    required bool veg,
    required String image,
    required VoidCallback onAdd,
    required VoidCallback onRemove,
    required VoidCallback onDelete,
    required bool isSmallScreen,
    required double itemImageSize,
    required double itemTitleSize,
    required double itemPriceSize,
    required double spacingSmall,
  }) {
    return Container(
      padding: EdgeInsets.all(spacingSmall + 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              image,
              width: itemImageSize,
              height: itemImageSize,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: itemImageSize,
                  height: itemImageSize,
                  color: Colors.grey.shade200,
                  child:
                      const Icon(Icons.fastfood, size: 40, color: Colors.grey),
                );
              },
            ),
          ),
          SizedBox(width: spacingSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: itemTitleSize,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: spacingSmall - 4),
                Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: spacingSmall - 2,
                      color: veg ? Colors.green : Colors.red,
                    ),
                    SizedBox(width: spacingSmall - 4),
                    Text(
                      veg ? "Veg" : "Non-veg",
                      style: TextStyle(fontSize: itemTitleSize - 6),
                    ),
                  ],
                ),
                SizedBox(height: spacingSmall - 4),
                Text(
                  "৳$price",
                  style: TextStyle(
                    fontSize: itemPriceSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              IconButton(
                onPressed: onDelete,
                icon: Icon(Icons.delete_outline, size: itemTitleSize - 4),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: onRemove,
                      icon: Icon(
                        Icons.remove,
                        color: Colors.green,
                        size: itemTitleSize - 6,
                      ),
                    ),
                    Text(
                      qty.toString(),
                      style: TextStyle(fontSize: itemTitleSize - 2),
                    ),
                    IconButton(
                      onPressed: onAdd,
                      icon: Icon(
                        Icons.add_circle,
                        color: const Color(0xffFF5A1F),
                        size: itemTitleSize - 2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xffFF5A1F),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showClearCartDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text("Clear Cart"),
          content: const Text(
              "Are you sure you want to remove all items from your cart?"),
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
              onPressed: () {
                setState(() {
                  biryaniQty = 0;
                  drinkQty = 0;
                });
                if (mounted) {
                  Navigator.pop(dialogContext);
                }
                _showSnackBar(context, "Cart Cleared");
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text("Clear"),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteItemDialog(
      BuildContext context, String itemName, VoidCallback onDelete) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text("Remove Item"),
          content:
              Text("Are you sure you want to remove $itemName from your cart?"),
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
              onPressed: () {
                onDelete();
                if (mounted) {
                  Navigator.pop(dialogContext);
                }
                _showSnackBar(context, "$itemName removed from cart");
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text("Remove"),
            ),
          ],
        );
      },
    );
  }
}
