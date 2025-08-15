import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wine_bubbles_now/data/models/ad_banner.dart' as models;
import 'package:wine_bubbles_now/features/admin/admin_provider.dart';
import 'package:wine_bubbles_now/widgets/app_button.dart';

class AdBannerAdapter {
  static models.AdBanner toModel(AdBanner providerBanner) {
    return models.AdBanner(
      id: providerBanner.id,
      imageUrl: providerBanner.imageUrl,
      redirectUrl: '', // Default value
      targetCategory: null, // Default value
      location: null, // Default value
      isActive: providerBanner.isActive,
    );
  }

  static AdBanner toProvider(models.AdBanner modelBanner) {
    return AdBanner(
      id: modelBanner.id,
      imageUrl: modelBanner.imageUrl,
      isActive: modelBanner.isActive,
    );
  }
}

class AdBannerManagementScreen extends StatelessWidget {
  const AdBannerManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminProvider>(context);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _showAddBannerDialog(context),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'Search banners',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => provider.refreshData(),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: provider.banners.length + (provider.hasMoreBanners ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == provider.banners.length) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: provider.isLoadingMore
                            ? const CircularProgressIndicator()
                            : TextButton(
                                onPressed: () => provider.loadMoreBanners(),
                                child: const Text('Load More'),
                              ),
                      ),
                    );
                  }

                  final providerBanner = provider.banners[index];
                  final banner = AdBannerAdapter.toModel(providerBanner);
                  
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Column(
                      children: [
                        ListTile(
                          title: Text(banner.targetCategory ?? 'General Banner'),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (banner.location != null)
                                Text('Location: ${banner.location}'),
                              Text('Redirects to: ${banner.redirectUrl}'),
                            ],
                          ),
                          trailing: Switch(
                            value: banner.isActive,
                            onChanged: (value) => _toggleBannerStatus(context, banner, value),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: AspectRatio(
                            aspectRatio: 16/9,
                            child: Image.network(
                              banner.imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => 
                                const Center(child: Icon(Icons.broken_image)),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              AppButton(
                                text: 'Edit',
                                onPressed: () => _editBanner(context, banner),
                                width: 100,
                              ),
                              const SizedBox(width: 8),
                              AppButton(
                                text: 'Delete',
                                onPressed: () => _showDeleteConfirmation(context, banner),
                                backgroundColor: Colors.red[100],
                                textColor: Colors.red,
                                width: 100,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _toggleBannerStatus(BuildContext context, models.AdBanner banner, bool newStatus) async {
    final updatedBanner = banner.copyWith(isActive: newStatus);
    final providerBanner = AdBannerAdapter.toProvider(updatedBanner);
    final success = await Provider.of<AdminProvider>(context, listen: false)
        .updateBannerStatus(providerBanner);
    
    if (success && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Banner ${newStatus ? 'activated' : 'deactivated'}')),
      );
    }
  }

  Future<void> _editBanner(BuildContext context, models.AdBanner banner) async {
    final result = await showDialog<models.AdBanner>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Banner'),
        content: _BannerForm(
          initialBanner: banner,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final form = context.findAncestorStateOfType<_BannerFormState>();
              if (form != null && form._formKey.currentState!.validate()) {
                final updatedBanner = banner.copyWith(
                  imageUrl: form._imageUrlController.text,
                  redirectUrl: form._redirectUrlController.text,
                  targetCategory: form._categoryController.text.isEmpty 
                      ? null 
                      : form._categoryController.text,
                  location: form._locationController.text.isEmpty
                      ? null
                      : form._locationController.text,
                );
                Navigator.pop(context, updatedBanner);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (result != null && context.mounted) {
      final providerBanner = AdBannerAdapter.toProvider(result);
      final success = await Provider.of<AdminProvider>(context, listen: false)
          .updateBannerStatus(providerBanner);
      
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Banner updated successfully')),
        );
      }
    }
  }

  Future<void> _showDeleteConfirmation(BuildContext context, models.AdBanner banner) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Banner'),
        content: const Text('This will remove the banner permanently. Continue?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      // Since we can't delete, just show a message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Delete functionality not implemented')),
      );
    }
  }

  Future<void> _showAddBannerDialog(BuildContext context) async {
    final result = await showDialog<models.AdBanner>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Banner'),
        content: const _BannerForm(),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final form = context.findAncestorStateOfType<_BannerFormState>();
              if (form != null && form._formKey.currentState!.validate()) {
                final newBanner = models.AdBanner(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  imageUrl: form._imageUrlController.text,
                  redirectUrl: form._redirectUrlController.text,
                  targetCategory: form._categoryController.text.isEmpty 
                      ? null 
                      : form._categoryController.text,
                  location: form._locationController.text.isEmpty
                      ? null
                      : form._locationController.text,
                );
                Navigator.pop(context, newBanner);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );

    if (result != null && context.mounted) {
      // Since we can't add, just show a message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add functionality not implemented')),
      );
    }
  }
}

class _BannerForm extends StatefulWidget {
  final models.AdBanner? initialBanner;

  const _BannerForm({this.initialBanner});

  @override
  State<_BannerForm> createState() => _BannerFormState();
}

class _BannerFormState extends State<_BannerForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _imageUrlController;
  late final TextEditingController _redirectUrlController;
  late final TextEditingController _categoryController;
  late final TextEditingController _locationController;

  @override
  void initState() {
    super.initState();
    _imageUrlController = TextEditingController(
      text: widget.initialBanner?.imageUrl ?? '');
    _redirectUrlController = TextEditingController(
      text: widget.initialBanner?.redirectUrl ?? '');
    _categoryController = TextEditingController(
      text: widget.initialBanner?.targetCategory ?? '');
    _locationController = TextEditingController(
      text: widget.initialBanner?.location ?? '');
  }

  @override
  void dispose() {
    _imageUrlController.dispose();
    _redirectUrlController.dispose();
    _categoryController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _imageUrlController,
              decoration: const InputDecoration(
                labelText: 'Image URL*',
                hintText: 'https://example.com/banner.jpg',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter an image URL';
                }
                if (!Uri.tryParse(value)!.isAbsolute) {
                  return 'Please enter a valid URL';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _redirectUrlController,
              decoration: const InputDecoration(
                labelText: 'Redirect URL*',
                hintText: 'https://example.com',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a redirect URL';
                }
                if (!Uri.tryParse(value)!.isAbsolute) {
                  return 'Please enter a valid URL';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _categoryController,
              decoration: const InputDecoration(
                labelText: 'Target Category',
                hintText: 'Optional category',
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Location',
                hintText: 'Optional location',
              ),
            ),
          ],
        ),
      ),
    );
  }
}