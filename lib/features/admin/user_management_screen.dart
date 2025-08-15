import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wine_bubbles_now/features/admin/admin_provider.dart';

class UserManagementScreen extends StatelessWidget {
  const UserManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminProvider>(context);

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'Search users',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.filter_alt),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => provider.refreshData(),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: provider.users.length + (provider.hasMoreUsers ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == provider.users.length) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: provider.isLoadingMore
                            ? const CircularProgressIndicator()
                            : TextButton(
                                onPressed: () => provider.loadMoreUsers(),
                                child: const Text('Load More'),
                              ),
                      ),
                    );
                  }

                  final user = provider.users[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user.name,
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 4),
                                Text('ID: ${user.id}'),
                              ],
                            ),
                          ),
                          Switch(
                            value: user.isActive,
                            onChanged: (value) async {
                              final updatedUser = User(
                                id: user.id,
                                name: user.name,
                                isActive: value,
                              );
                              await provider.updateUserStatus(updatedUser);
                            },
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
    );
  }
}