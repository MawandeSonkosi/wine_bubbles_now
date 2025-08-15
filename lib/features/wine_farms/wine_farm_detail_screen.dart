import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';
import 'package:wine_bubbles_now/features/wine_farms/wine_farm_provider.dart';

const _kPrimary = Color(0xFF7A0026); // dark red
const _kAccent = Color(0xFFE6C79C); // beige
const _kBg = Color(0xFF121212);     // dark background
const _kCardBg = Color(0xFF2A2A2A);  // card background

class WineFarmDetailScreen extends ConsumerStatefulWidget {
  final int farmId;

  const WineFarmDetailScreen({Key? key, required this.farmId}) : super(key: key);

  @override
  ConsumerState<WineFarmDetailScreen> createState() => _WineFarmDetailScreenState();
}

class _WineFarmDetailScreenState extends ConsumerState<WineFarmDetailScreen> {
  String searchQuery = '';
  final List<String> filterCategories = [
    'All Farms',
    'Western Cape',
    'Gauteng',
    'KwaZulu-Natal',
  ];

  void _search(String query) {
    setState(() {
      searchQuery = query;
    });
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
      color: _kCardBg,
      items: filterCategories.map((type) {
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
      _search(selectedType);
    }
  }

  @override
  Widget build(BuildContext context) {
    final wineFarmAsync = ref.watch(wineFarmProvider(widget.farmId));

    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg,
        title: const Text(
          'Wine Farms',
          style: TextStyle(
            color: _kAccent,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: _kAccent),
          onPressed: () => Navigator.pop(context),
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
      body: wineFarmAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: _kAccent)),
        error: (err, _) => Center(child: Text('Error: $err', style: const TextStyle(color: _kAccent))),
        data: (farm) => Column(
          children: [
            // Search and Filter Row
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
                        onChanged: _search,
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

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Combined Farm Card
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 24),
                      decoration: BoxDecoration(
                        color: _kCardBg,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Farm Image
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                            child: Image.network(
                              farm.imageUrl,
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                height: 200,
                                color: Colors.grey[800],
                                child: const Icon(Icons.landscape, color: Colors.white, size: 60),
                              ),
                            ),
                          ),

                          // Farm Name & Location
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  farm.name,
                                  style: const TextStyle(
                                    color: _kAccent,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  farm.location,
                                  style: const TextStyle(
                                    color: _kAccent,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Description
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                            child: Text(
                              farm.description,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Video Button
                    if (farm.videoUrl != null && farm.videoUrl!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _kPrimary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => VideoPlayerScreen(videoUrl: farm.videoUrl!),
                                ),
                              );
                            },
                            child: const Text(
                              "Watch Vineyard Tour",
                              style: TextStyle(
                                color: _kAccent,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VideoPlayerScreen extends StatefulWidget {
  final String videoUrl;

  const VideoPlayerScreen({Key? key, required this.videoUrl}) : super(key: key);

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.videoUrl)
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        title: const Text("Vineyard Tour", style: TextStyle(color: _kAccent)),
        backgroundColor: _kBg,
        iconTheme: const IconThemeData(color: _kAccent),
      ),
      body: Center(
        child: _controller.value.isInitialized
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: VideoPlayer(_controller),
            ),
            IconButton(
              icon: Icon(
                _isPlaying ? Icons.pause : Icons.play_arrow,
                size: 40,
                color: _kAccent,
              ),
              onPressed: () {
                setState(() {
                  if (_isPlaying) {
                    _controller.pause();
                  } else {
                    _controller.play();
                  }
                  _isPlaying = !_isPlaying;
                });
              },
            )
          ],
        )
            : const CircularProgressIndicator(color: _kAccent),
      ),
    );
  }
}
