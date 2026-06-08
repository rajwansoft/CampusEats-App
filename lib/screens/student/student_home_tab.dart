import 'package:flutter/material.dart';

class StudentHomeTab extends StatefulWidget {
  const StudentHomeTab({super.key});

  @override
  State<StudentHomeTab> createState() => _StudentHomeTabState();
}

class _StudentHomeTabState extends State<StudentHomeTab> {
  String selectedCategory = "All";

  final List<String> categories = [
    "All",
    "Biryani",
    "Burgers",
    "Pizza",
    "Chinese",
    "Fast Food"
  ];

  final List<Map<String, dynamic>> restaurants = [
    {
      "name": "Biryani House",
      "location": "North Campus",
      "category": "Biryani",
      "rating": "4.2",
      "reviews": "245",
      "time": "25 min",
      "distance": "500m",
      "price": "৳250",
      "imageColor": 0xFFFFB088,
    },
    {
      "name": "Burger King",
      "location": "West Wing",
      "category": "Burgers",
      "rating": "4.0",
      "reviews": "189",
      "time": "15 min",
      "distance": "300m",
      "price": "৳180",
      "imageColor": 0xFF76D39A,
    },
    {
      "name": "Pizza Corner",
      "location": "Library Hub",
      "category": "Pizza",
      "rating": "4.5",
      "reviews": "312",
      "time": "30 min",
      "distance": "800m",
      "price": "৳350",
      "imageColor": 0xFF63D1BE,
    },
    {
      "name": "Chinese Wok",
      "location": "Canteen Row",
      "category": "Chinese",
      "rating": "4.1",
      "reviews": "167",
      "time": "20 min",
      "distance": "450m",
      "price": "৳220",
      "imageColor": 0xFFFFB088,
    },
    {
      "name": "Kacchi Bhai",
      "location": "South Campus",
      "category": "Biryani",
      "rating": "4.3",
      "reviews": "198",
      "time": "35 min",
      "distance": "1.2km",
      "price": "৳320",
      "imageColor": 0xFF76D39A,
    },
    {
      "name": "Food Village",
      "location": "Central Plaza",
      "category": "Fast Food",
      "rating": "3.9",
      "reviews": "456",
      "time": "12 min",
      "distance": "200m",
      "price": "৳150",
      "imageColor": 0xFFFFB088,
    },
  ];

  List<Map<String, dynamic>> get filteredRestaurants {
    if (selectedCategory == "All") {
      return restaurants;
    }
    return restaurants.where((r) => r['category'] == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1200;

    // Responsive Dimensions
    final padding = isSmallScreen ? 12.0 : (isTablet ? 16.0 : 20.0);
    final locationIconSize = isSmallScreen ? 18.0 : (isTablet ? 20.0 : 22.0);
    final locationTextSize = isSmallScreen ? 12.0 : (isTablet ? 14.0 : 16.0);
    final logoSize = isSmallScreen ? 22.0 : (isTablet ? 24.0 : 26.0);
    final searchBarHeight = isSmallScreen ? 50.0 : (isTablet ? 55.0 : 60.0);
    final bannerHeight = isSmallScreen ? 100.0 : (isTablet ? 110.0 : 120.0);
    final bannerTitleSize = isSmallScreen ? 18.0 : (isTablet ? 20.0 : 22.0);
    final bannerSubtitleSize = isSmallScreen ? 10.0 : (isTablet ? 11.0 : 12.0);
    final sectionTitleSize = isSmallScreen ? 16.0 : (isTablet ? 18.0 : 20.0);
    final chipPaddingH = isSmallScreen ? 12.0 : (isTablet ? 14.0 : 16.0);
    final chipPaddingV = isSmallScreen ? 6.0 : (isTablet ? 7.0 : 8.0);
    final chipFontSize = isSmallScreen ? 12.0 : (isTablet ? 13.0 : 14.0);
    final cardImageHeight = isSmallScreen ? 140.0 : (isTablet ? 155.0 : 170.0);
    final restaurantNameSize = isSmallScreen ? 18.0 : (isTablet ? 19.0 : 20.0);
    final restaurantInfoSize = isSmallScreen ? 11.0 : (isTablet ? 12.0 : 13.0);
    final priceSize = isSmallScreen ? 16.0 : (isTablet ? 17.0 : 18.0);
    final buttonHeight = isSmallScreen ? 40.0 : (isTablet ? 45.0 : 48.0);
    final buttonFontSize = isSmallScreen ? 12.0 : (isTablet ? 13.0 : 14.0);

    final spacingSmall = isSmallScreen ? 8.0 : (isTablet ? 10.0 : 12.0);
    final spacingMedium = isSmallScreen ? 14.0 : (isTablet ? 16.0 : 18.0);
    final spacingLarge = isSmallScreen ? 20.0 : (isTablet ? 22.0 : 24.0);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header with location
              Row(
                children: [
                  Icon(Icons.location_on_outlined,
                      color: Colors.green, size: locationIconSize),
                  SizedBox(width: spacingSmall),
                  Expanded(
                    child: Text(
                      "Deliver to University Campus Area",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: locationTextSize,
                      ),
                    ),
                  ),
                  Text(
                    "CampusEats",
                    style: TextStyle(
                      fontSize: logoSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[800],
                    ),
                  ),
                ],
              ),
              SizedBox(height: spacingMedium),

              /// Search Bar
              Container(
                height: searchBarHeight,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    icon: Icon(Icons.search,
                        color: Colors.grey[600], size: locationIconSize),
                    hintText: "Search for food or restaurants",
                    hintStyle: TextStyle(
                        color: Colors.grey[400], fontSize: locationTextSize),
                  ),
                  onChanged: (value) {},
                ),
              ),
              SizedBox(height: spacingMedium),

              /// Offer Banner
              Container(
                height: bannerHeight,
                padding: EdgeInsets.all(spacingMedium),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xff1b7f4b),
                      Colors.green.shade400,
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: spacingSmall,
                              vertical: spacingSmall - 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "Limited Offer",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: bannerSubtitleSize,
                              ),
                            ),
                          ),
                          SizedBox(height: spacingSmall - 2),
                          Text(
                            "Flat 20% OFF",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: bannerTitleSize,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "On orders above ৳500",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: bannerSubtitleSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: ElevatedButton(
                        onPressed: () {
                          _showSnackBar(context, "Claim Now - Coming Soon");
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.green[800],
                          minimumSize:
                              Size(isSmallScreen ? 80 : 100, buttonHeight - 5),
                          padding:
                              EdgeInsets.symmetric(horizontal: spacingSmall),
                        ),
                        child: Text(
                          "Claim Now",
                          style: TextStyle(
                            fontSize: bannerSubtitleSize + 1,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: spacingLarge),

              /// Categories
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Quick Categories",
                    style: TextStyle(
                      fontSize: sectionTitleSize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      _showSnackBar(context, "All Categories");
                    },
                    child: Text(
                      "See all",
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: locationTextSize,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: spacingMedium),

              /// Category Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories.map((category) {
                    return _categoryChip(
                      category,
                      selectedCategory == category,
                      chipPaddingH,
                      chipPaddingV,
                      chipFontSize,
                    );
                  }).toList(),
                ),
              ),
              SizedBox(height: spacingLarge),

              /// Restaurants near you
              Text(
                "Restaurants near you",
                style: TextStyle(
                  fontSize: sectionTitleSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: spacingMedium),

              /// Restaurant Cards
              if (filteredRestaurants.isNotEmpty)
                ...filteredRestaurants.map((restaurant) => Padding(
                      padding: EdgeInsets.only(bottom: spacingMedium),
                      child: _restaurantCard(
                        name: restaurant['name'],
                        location: restaurant['location'],
                        category: restaurant['category'],
                        rating: restaurant['rating'],
                        reviews: restaurant['reviews'],
                        time: restaurant['time'],
                        distance: restaurant['distance'],
                        price: restaurant['price'],
                        imageColor: restaurant['imageColor'],
                        cardImageHeight: cardImageHeight,
                        restaurantNameSize: restaurantNameSize,
                        restaurantInfoSize: restaurantInfoSize,
                        priceSize: priceSize,
                        buttonHeight: buttonHeight,
                        buttonFontSize: buttonFontSize,
                        spacingSmall: spacingSmall,
                      ),
                    ))
              else
                Center(
                  child: Padding(
                    padding: EdgeInsets.all(spacingLarge * 2),
                    child: Column(
                      children: [
                        Icon(Icons.restaurant, size: 64, color: Colors.grey),
                        SizedBox(height: spacingMedium),
                        Text(
                          "No restaurants found",
                          style: TextStyle(
                              fontSize: locationTextSize + 2,
                              color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _categoryChip(String text, bool selected, double chipPaddingH,
      double chipPaddingV, double chipFontSize) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = text;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: EdgeInsets.symmetric(
            horizontal: chipPaddingH, vertical: chipPaddingV),
        decoration: BoxDecoration(
          color: selected ? Colors.green[800] : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            fontSize: chipFontSize,
          ),
        ),
      ),
    );
  }

  Widget _restaurantCard({
    required String name,
    required String location,
    required String category,
    required String rating,
    required String reviews,
    required String time,
    required String distance,
    required String price,
    required int imageColor,
    required double cardImageHeight,
    required double restaurantNameSize,
    required double restaurantInfoSize,
    required double priceSize,
    required double buttonHeight,
    required double buttonFontSize,
    required double spacingSmall,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          // Image placeholder
          Container(
            height: cardImageHeight,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(imageColor),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    Icons.fastfood,
                    size: cardImageHeight / 2.5,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
                Positioned(
                  right: 10,
                  top: 10,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: spacingSmall, vertical: spacingSmall - 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.star,
                            size: restaurantInfoSize + 2, color: Colors.amber),
                        SizedBox(width: 4),
                        Text(
                          rating,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: restaurantInfoSize,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(spacingSmall + 2),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: TextStyle(
                          fontSize: restaurantNameSize,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      location,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: restaurantInfoSize - 1,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: spacingSmall - 2),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Text(
                        category,
                        style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: restaurantInfoSize - 1),
                      ),
                      SizedBox(width: spacingSmall - 2),
                      Text(
                        "• $reviews reviews",
                        style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: restaurantInfoSize - 1),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: spacingSmall),
                Row(
                  children: [
                    Icon(Icons.access_time,
                        size: restaurantInfoSize + 2, color: Colors.grey[600]),
                    SizedBox(width: 4),
                    Text(time,
                        style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: restaurantInfoSize - 1)),
                    SizedBox(width: spacingSmall + 2),
                    Icon(Icons.location_on_outlined,
                        size: restaurantInfoSize + 2, color: Colors.grey[600]),
                    SizedBox(width: 4),
                    Text(distance,
                        style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: restaurantInfoSize - 1)),
                    const Spacer(),
                    Text(
                      price,
                      style: TextStyle(
                        fontSize: priceSize,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[800],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: spacingSmall),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          _showSnackBar(context, "View Menu - $name");
                        },
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          minimumSize: Size(0, buttonHeight),
                        ),
                        child: Text(
                          "View Menu",
                          style: TextStyle(fontSize: buttonFontSize),
                        ),
                      ),
                    ),
                    SizedBox(width: spacingSmall),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          _showSnackBar(context, "Quick Order - $name");
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff9d5d37),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          minimumSize: Size(0, buttonHeight),
                        ),
                        child: Text(
                          "Quick Order",
                          style: TextStyle(
                            fontSize: buttonFontSize,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green[800],
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
