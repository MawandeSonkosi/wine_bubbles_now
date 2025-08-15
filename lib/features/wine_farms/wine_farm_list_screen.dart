import 'package:flutter/material.dart';
import 'package:wine_bubbles_now/data/models/wine_farm.dart';
import 'package:wine_bubbles_now/features/wine_farms/wine_farms.dart';

const _kPrimary = Color(0xFF7A0026); // dark red
const _kAccent = Color(0xFFE6C79C); // beige
const _kBg = Color(0xFF0F0F0F);      // black background

class WineFarmListScreen extends StatefulWidget {
  const WineFarmListScreen({super.key});

  @override
  State<WineFarmListScreen> createState() => _WineFarmListScreenState();
}

class _WineFarmListScreenState extends State<WineFarmListScreen> {
  String _searchQuery = '';
  final List<String> filterCategories = [
    'All Farms',
    'Western Cape',
    'Gauteng',
    'KwaZulu-Natal',
  ];

  void _showFilterMenu(BuildContext context) async {
    final RenderBox button = context.findRenderObject() as RenderBox;
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final Offset offset = button.localToGlobal(Offset.zero);

    final String? selectedCategory = await showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
        offset.dx,
        offset.dy + button.size.height,
        offset.dx + button.size.width,
        offset.dy + button.size.height * 2,
      ),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: _kAccent.withOpacity(0.2)),
      ),
      color: Colors.grey[900],
      items: filterCategories.map((category) {
        return PopupMenuItem<String>(
          value: category,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              category,
              style: const TextStyle(
                color: _kAccent,
                fontSize: 16,
              ),
            ),
          ),
        );
      }).toList(),
    );

    if (selectedCategory != null) {
      // TODO: Implement filter logic based on selected category
      setState(() {
        _searchQuery = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredFarms = mockWineFarms.where((farm) =>
    farm.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        farm.location.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        farm.description.toLowerCase().contains(_searchQuery.toLowerCase())
    ).toList();

    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: _kAccent),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Wine Farms',
          style: TextStyle(
            color: _kAccent,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: _kAccent),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
          IconButton(
            icon: const Icon(Icons.person_outline, color: _kAccent),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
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
                      onChanged: (value) => setState(() => _searchQuery = value),
                      style: const TextStyle(color: _kAccent),
                      decoration: const InputDecoration.collapsed(
                        hintText: 'Search farms...',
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
          Expanded(
            child: filteredFarms.isEmpty
                ? const Center(
              child: Text(
                'No farms found',
                style: TextStyle(color: _kAccent, fontSize: 16),
              ),
            )
                : GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.68,
              ),
              itemCount: filteredFarms.length,
              itemBuilder: (context, index) {
                final farm = filteredFarms[index];
                return Card(
                  color: Colors.grey[900],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/wine_farm_detail',
                        arguments: farm.id,
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(14)),
                          child: Container(
                            height: 130,
                            color: Colors.grey[800],
                            child: Center(
                              child: Image.network(
                                farm.imageUrl,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                errorBuilder: (context, error, stackTrace) =>
                                    Icon(
                                      Icons.broken_image,
                                      color: Colors.grey[700],
                                      size: 40,
                                    ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 6),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                farm.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: _kAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                farm.location,
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                farm.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    color: Colors.white60, fontSize: 12),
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
        ],
      ),
    );
  }
}