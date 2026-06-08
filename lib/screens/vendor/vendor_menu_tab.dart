import 'package:flutter/material.dart';

class VendorMenuTab extends StatefulWidget {
  const VendorMenuTab({super.key});

  @override
  State<VendorMenuTab> createState() => _VendorMenuTabState();
}

class _VendorMenuTabState extends State<VendorMenuTab> {
  int selectedCategory = 0;

  // Text editing controllers for add/edit form
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _subtitleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String _selectedCategory = "Biryani";
  String _selectedFoodType = "Non-Veg"; // Veg / Non-Veg
  bool _isAvailable = true;
  bool _isEditing = false;
  String? _editingItemName;

  // Category options
  final List<String> _categoryOptions = [
    "Biryani",
    "Burgers",
    "Pizza",
    "Drinks",
    "Desserts",
    "Chinese"
  ];

  // Food type options
  final List<String> _foodTypeOptions = ["Veg", "Non-Veg"];

  // Sample menu items with dynamic data
  List<Map<String, dynamic>> menuItems = [
    {
      'name': 'Chicken Biryani',
      'subtitle': 'Authentic Hyderabadi biryani',
      'description':
          'Authentic Hyderabadi biryani with aromatic rice and tender chicken pieces. Served with raita.',
      'category': 'Biryani',
      'price': '250',
      'available': true,
      'foodType': 'Non-Veg',
      'vegColor': Colors.red,
      'image':
          'https://images.unsplash.com/photo-1563379091339-03246963d96a?w=400',
    },
    {
      'name': 'Mutton Biryani',
      'subtitle': 'Slow cooked tender mutton',
      'description':
          'Premium mutton biryani slow cooked with authentic spices.',
      'category': 'Biryani',
      'price': '350',
      'available': true,
      'foodType': 'Non-Veg',
      'vegColor': Colors.red,
      'image':
          'https://images.unsplash.com/photo-1633945274405-b6c8069047b0?w=400',
    },
    {
      'name': 'Veg Biryani',
      'subtitle': 'Mixed seasonal vegetables',
      'description':
          'Flavorful biryani with fresh vegetables and aromatic basmati rice.',
      'category': 'Biryani',
      'price': '180',
      'available': true,
      'foodType': 'Veg',
      'vegColor': Colors.green,
      'image':
          'https://images.unsplash.com/photo-1512058564366-18510be2db19?w=400',
    },
    {
      'name': 'Egg Biryani',
      'subtitle': 'Spiced eggs with long rice',
      'description':
          'Delicious egg biryani with boiled eggs and special masala.',
      'category': 'Biryani',
      'price': '150',
      'available': false,
      'foodType': 'Non-Veg',
      'vegColor': Colors.grey,
      'image':
          'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400',
    },
    {
      'name': 'Coca Cola',
      'subtitle': 'Chilled carbonated drink',
      'description': 'Refreshing chilled soft drink.',
      'category': 'Drinks',
      'price': '40',
      'available': true,
      'foodType': 'Veg',
      'vegColor': Colors.green,
      'image':
          'https://images.unsplash.com/photo-1581636625402-29b2a704ef13?w=400',
    },
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _subtitleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6F7),
      body: SafeArea(
        child: Column(
          children: [
            /// APPBAR
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      "Menu Management",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0D6B3D),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      _showSnackBar("Search - Coming Soon");
                    },
                    icon: const Icon(Icons.search),
                  ),
                  IconButton(
                    onPressed: () {
                      _showSnackBar("Filter - Coming Soon");
                    },
                    icon: const Icon(Icons.tune),
                  ),
                ],
              ),
            ),

            /// CONTENT
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                ),
                child: Column(
                  children: [
                    /// STATS CARD
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: statItem(
                              "Total Items",
                              "${menuItems.length}",
                              Colors.black,
                            ),
                          ),
                          Container(
                            height: 35,
                            width: 1,
                            color: Colors.grey.shade300,
                          ),
                          Expanded(
                            child: statItem(
                              "Available",
                              "${menuItems.where((item) => item['available'] == true).length}",
                              const Color(0xFF0D6B3D),
                            ),
                          ),
                          Container(
                            height: 35,
                            width: 1,
                            color: Colors.grey.shade300,
                          ),
                          Expanded(
                            child: statItem(
                              "Out of Stock",
                              "${menuItems.where((item) => item['available'] == false).length}",
                              Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    /// CATEGORY CHIPS
                    SizedBox(
                      height: 42,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          categoryChip("All Items", 0),
                          const SizedBox(width: 10),
                          categoryChip("Biryani", 1),
                          const SizedBox(width: 10),
                          categoryChip("Burgers", 2),
                          const SizedBox(width: 10),
                          categoryChip("Pizza", 3),
                          const SizedBox(width: 10),
                          categoryChip("Drinks", 4),
                          const SizedBox(width: 10),
                          categoryChip("Desserts", 5),
                          const SizedBox(width: 10),
                          categoryChip("Chinese", 6),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    /// MENU ITEMS LIST
                    ..._getFilteredMenuItems().map((item) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: menuItemCard(item: item),
                        )),
                    const SizedBox(height: 80), // Extra space for FAB
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFA15E35),
        onPressed: () {
          _resetForm();
          _isEditing = false;
          _editingItemName = null;
          _showAddEditBottomSheet();
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }

  /// ==========================
  /// STAT ITEM
  /// ==========================
  Widget statItem(
    String title,
    String value,
    Color valueColor,
  ) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: valueColor,
          ),
        ),
      ],
    );
  }

  /// ==========================
  /// CATEGORY CHIP
  /// ==========================
  Widget categoryChip(
    String title,
    int index,
  ) {
    final selected = selectedCategory == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF66C58B) : const Color(0xffE8E8E8),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  /// ==========================
  /// MENU ITEM CARD
  /// ==========================
  Widget menuItemCard({
    required Map<String, dynamic> item,
  }) {
    final name = item['name'];
    final subtitle = item['subtitle'];
    final category = item['category'];
    final price = item['price'];
    final available = item['available'];
    final vegColor = item['vegColor'];
    final image = item['image'];

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  image,
                  width: 72,
                  height: 72,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 72,
                      height: 72,
                      color: Colors.grey.shade200,
                      child: const Icon(
                        Icons.fastfood,
                        color: Colors.grey,
                        size: 32,
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                left: 4,
                top: 4,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: vegColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Text(
                      "৳$price",
                      style: TextStyle(
                        color:
                            available ? const Color(0xFF0D6B3D) : Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: available
                        ? const Color(0xffDFF2E5)
                        : const Color(0xffE5E5E5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    category,
                    style: TextStyle(
                      fontSize: 11,
                      color: available ? const Color(0xFF0D6B3D) : Colors.grey,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        _openEditForm(item);
                      },
                      child: const Icon(
                        Icons.edit_outlined,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 16),
                    GestureDetector(
                      onTap: () {
                        _showDeleteConfirmation(name);
                      },
                      child: const Icon(
                        Icons.delete_outline,
                        color: Colors.red,
                        size: 18,
                      ),
                    ),
                    const Spacer(),
                    Switch(
                      value: available,
                      activeColor: const Color(0xFF66C58B),
                      onChanged: (value) {
                        setState(() {
                          _toggleAvailability(name, value);
                        });
                      },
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

  /// ==========================
  /// ADD/EDIT BOTTOM SHEET
  /// ==========================
  void _showAddEditBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.85,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  /// Drag handle
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),

                  /// Title
                  Text(
                    _isEditing ? "Edit Food Item" : "Add New Food",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D6B3D),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isEditing
                        ? "Update your food item details"
                        : "Add a new item to your menu",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),

                  /// Form Fields
                  Expanded(
                    child: SingleChildScrollView(
                      controller: scrollController,
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// Image Upload Placeholder
                          Center(
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              child: const Icon(
                                Icons.cloud_upload_outlined,
                                size: 40,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Center(
                            child: Text(
                              "Tap to upload image",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),

                          /// Food Name
                          const Text(
                            "Food Name *",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              hintText: "e.g., Chicken Biryani",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFF0D6B3D),
                                  width: 2,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          /// Price
                          const Text(
                            "Price *",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _priceController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: "e.g., 250",
                              prefixText: "৳ ",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFF0D6B3D),
                                  width: 2,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          /// Subtitle
                          const Text(
                            "Short Subtitle",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _subtitleController,
                            maxLines: 2,
                            decoration: InputDecoration(
                              hintText: "Short description shown on card",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          /// Description
                          const Text(
                            "Full Description",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _descriptionController,
                            maxLines: 3,
                            decoration: InputDecoration(
                              hintText: "Detailed description of the food item",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          /// Category Dropdown
                          const Text(
                            "Category *",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey.shade300,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: _selectedCategory,
                                isExpanded: true,
                                icon: const Icon(Icons.keyboard_arrow_down),
                                items: _categoryOptions.map((category) {
                                  return DropdownMenuItem(
                                    value: category,
                                    child: Text(category),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    _selectedCategory = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          /// Food Type
                          const Text(
                            "Food Type *",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: _foodTypeOptions.map((type) {
                              final isSelected = _selectedFoodType == type;
                              return Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _selectedFoodType = type;
                                    });
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 8),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? const Color(0xFF66C58B)
                                          : Colors.grey.shade100,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: isSelected
                                            ? const Color(0xFF0D6B3D)
                                            : Colors.grey.shade300,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 10,
                                          height: 10,
                                          decoration: BoxDecoration(
                                            color: type == "Veg"
                                                ? Colors.green
                                                : Colors.red,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          type,
                                          style: TextStyle(
                                            color: isSelected
                                                ? Colors.white
                                                : Colors.black87,
                                            fontWeight: isSelected
                                                ? FontWeight.w600
                                                : FontWeight.normal,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 16),

                          /// Availability Toggle
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Available",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              Switch(
                                value: _isAvailable,
                                activeColor: const Color(0xFF66C58B),
                                onChanged: (value) {
                                  setState(() {
                                    _isAvailable = value;
                                  });
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 32),

                          /// Action Buttons
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    side: BorderSide(
                                      color: Colors.grey.shade400,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text("Cancel"),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () {
                                    _saveFoodItem();
                                    Navigator.pop(context);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFA15E35),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    _isEditing ? "Update Item" : "Add Item",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  /// ==========================
  /// OPEN EDIT FORM
  /// ==========================
  void _openEditForm(Map<String, dynamic> item) {
    _isEditing = true;
    _editingItemName = item['name'];

    _nameController.text = item['name'];
    _priceController.text = item['price'].toString();
    _subtitleController.text = item['subtitle'];
    _descriptionController.text = item['description'] ?? '';
    _selectedCategory = item['category'];
    _selectedFoodType = item['foodType'] ??
        (item['vegColor'] == Colors.green ? "Veg" : "Non-Veg");
    _isAvailable = item['available'];

    _showAddEditBottomSheet();
  }

  /// ==========================
  /// RESET FORM
  /// ==========================
  void _resetForm() {
    _nameController.clear();
    _priceController.clear();
    _subtitleController.clear();
    _descriptionController.clear();
    _selectedCategory = "Biryani";
    _selectedFoodType = "Non-Veg";
    _isAvailable = true;
  }

  /// ==========================
  /// SAVE FOOD ITEM
  /// ==========================
  void _saveFoodItem() {
    final name = _nameController.text.trim();
    final price = _priceController.text.trim();
    final subtitle = _subtitleController.text.trim();
    final description = _descriptionController.text.trim();

    if (name.isEmpty || price.isEmpty) {
      _showSnackBar("Please fill all required fields");
      return;
    }

    final vegColor = _selectedFoodType == "Veg" ? Colors.green : Colors.red;

    final newItem = {
      'name': name,
      'subtitle': subtitle.isEmpty ? "Delicious food item" : subtitle,
      'description': description.isEmpty
          ? "A delicious food item from our kitchen"
          : description,
      'category': _selectedCategory,
      'price': price,
      'available': _isAvailable,
      'foodType': _selectedFoodType,
      'vegColor': vegColor,
      'image':
          'https://images.unsplash.com/photo-1563379091339-03246963d96a?w=400',
    };

    setState(() {
      if (_isEditing && _editingItemName != null) {
        // Update existing item
        final index =
            menuItems.indexWhere((item) => item['name'] == _editingItemName);
        if (index != -1) {
          menuItems[index] = newItem;
        }
        _showSnackBar("$name updated successfully");
      } else {
        // Add new item
        menuItems.add(newItem);
        _showSnackBar("$name added successfully");
      }
    });

    _resetForm();
    _isEditing = false;
    _editingItemName = null;
  }

  /// ==========================
  /// HELPER METHODS
  /// ==========================

  List<Map<String, dynamic>> _getFilteredMenuItems() {
    if (selectedCategory == 0) {
      return menuItems;
    }

    String filterCategory = "";
    switch (selectedCategory) {
      case 1:
        filterCategory = "Biryani";
        break;
      case 2:
        filterCategory = "Burgers";
        break;
      case 3:
        filterCategory = "Pizza";
        break;
      case 4:
        filterCategory = "Drinks";
        break;
      case 5:
        filterCategory = "Desserts";
        break;
      case 6:
        filterCategory = "Chinese";
        break;
      default:
        return menuItems;
    }

    return menuItems
        .where((item) => item['category'] == filterCategory)
        .toList();
  }

  void _toggleAvailability(String name, bool value) {
    setState(() {
      final index = menuItems.indexWhere((item) => item['name'] == name);
      if (index != -1) {
        menuItems[index]['available'] = value;
        if (!value) {
          menuItems[index]['vegColor'] = Colors.grey;
        } else {
          final foodType = menuItems[index]['foodType'];
          menuItems[index]['vegColor'] =
              foodType == "Veg" ? Colors.green : Colors.red;
        }
      }
    });

    _showSnackBar(
        value ? "$name is now available" : "$name is now unavailable");
  }

  void _showDeleteConfirmation(String name) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Delete Item"),
          content: Text("Are you sure you want to delete $name?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  menuItems.removeWhere((item) => item['name'] == name);
                });
                Navigator.pop(context);
                _showSnackBar("$name deleted successfully");
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF0D6B3D),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
