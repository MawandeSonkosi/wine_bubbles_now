import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/core/routes.dart';
import 'package:wine_bubbles_now/data/models/add_on.dart';
import 'package:wine_bubbles_now/features/addons/add_on_provider.dart';
import 'package:wine_bubbles_now/features/cart/cart_provider.dart'; // Add this import

const _kPrimary = Color(0xFF7A0026);
const _kAccent = Color(0xFFE6C79C);
const _kBg = Color(0xFF121212);

class AddOnListScreen extends ConsumerStatefulWidget {
  const AddOnListScreen({super.key});

  @override
  ConsumerState<AddOnListScreen> createState() => _AddOnListScreenState();
}

class _AddOnListScreenState extends ConsumerState<AddOnListScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'All';
  final TextEditingController _searchController = TextEditingController();
  final List<String> _categories = ['All', 'Biltong', 'Cheese Platter', 'Chocolate'];
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      if (args != null && args['initialCategory'] != null) {
        setState(() {
          _selectedCategory = args['initialCategory'] as String;
          _searchQuery = '';
          _searchController.clear();
        });
      }
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFilterMenu(BuildContext context) async {
    final RenderBox button = context.findRenderObject() as RenderBox;
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final Offset offset = button.localToGlobal(Offset.zero);

    final String? selectedType = await showMenu<String>(
      context: context,
      position: RelativeRect.fromSize(
        Rect.fromPoints(
          offset + Offset(0, button.size.height),
          offset + Offset(button.size.width, button.size.height * 2),
        ),
        overlay.size,
      ),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: _kAccent.withOpacity(0.2)),
      ),
      color: const Color(0xFF2A2A2A),
      items: _categories.map((type) {
        return PopupMenuItem<String>(
          value: type,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              type,
              style: const TextStyle(
                color: _kAccent,
                fontSize: 16,
              ),
            ),
          ),
        );
      }).toList(),
    );

    if (selectedType != null) {
      setState(() {
        _selectedCategory = selectedType;
        _searchQuery = '';
        _searchController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final addOns = ref.watch(filteredAddOnsProvider({
      'searchQuery': _searchQuery,
      'category': _selectedCategory == 'All' ? null : _selectedCategory,
    }));

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back, color: _kAccent),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'ADD-ONS',
                        style: TextStyle(
                          color: _kAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  // Cart and Profile Icons with Cart Badge
                  Row(
                    children: [
                      Stack(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.shopping_cart_outlined),
                            color: _kAccent,
                            onPressed: () {
                              Navigator.pushNamed(context, AppRoutes.cart);
                            },
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            child: ref.watch(cartProvider).isEmpty
                                ? const SizedBox()
                                : Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: _kPrimary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 16,
                                minHeight: 16,
                              ),
                              child: Text(
                                ref
                                    .watch(cartProvider)
                                    .fold<int>(0, (sum, item) => sum + item.quantity)
                                    .toString(),
                                style: const TextStyle(
                                  color: _kAccent,
                                  fontSize: 10,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.person_outline, color: _kAccent),
                    ],
                  ),
                ],
              ),
            ),

            // Search and Filter
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: _kPrimary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: _kAccent),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) => setState(() => _searchQuery = value),
                        style: const TextStyle(color: _kAccent),
                        decoration: const InputDecoration.collapsed(
                          hintText: 'Search add-ons',
                          hintStyle: TextStyle(color: _kAccent),
                        ),
                      ),
                    ),
                    Builder(
                      builder: (context) => IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: const Icon(Icons.filter_list, color: _kAccent),
                        onPressed: () => _showFilterMenu(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            if (_selectedCategory != 'All')
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Text(
                      'Category: ',
                      style: TextStyle(
                        color: _kAccent.withOpacity(0.7),
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      _selectedCategory,
                      style: const TextStyle(
                        color: _kAccent,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 8),

            // Add-On Grid
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: addOns.isEmpty
                    ? Center(
                  child: Text(
                    'No add-ons found',
                    style: TextStyle(
                      color: _kAccent.withOpacity(0.7),
                      fontSize: 16,
                    ),
                  ),
                )
                    : GridView.builder(
                  itemCount: addOns.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.7,
                  ),
                  itemBuilder: (context, index) {
                    final addOn = addOns[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.addOnDetail,
                          arguments: {'addOn': addOn},
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF2A2A2A),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius:
                                const BorderRadius.vertical(top: Radius.circular(12)),
                                child: addOn.imageUrl != null
                                    ? Image.asset(
                                  addOn.imageUrl!,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Container(
                                        color: Colors.grey[800],
                                        child: const Icon(Icons.celebration,
                                            color: Colors.white, size: 40),
                                      ),
                                )
                                    : Container(
                                  color: Colors.grey[800],
                                  child: const Icon(Icons.celebration,
                                      color: Colors.white, size: 40),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Text(
                                    addOn.name,
                                    style: const TextStyle(color: _kAccent),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'R${addOn.price.toStringAsFixed(2)}',
                                    style: const TextStyle(color: _kAccent),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    addOn.category,
                                    style: TextStyle(
                                      color: _kAccent.withOpacity(0.7),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
