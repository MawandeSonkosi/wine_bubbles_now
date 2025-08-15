import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:wine_bubbles_now/features/admin/admin_provider.dart';
import 'package:wine_bubbles_now/widgets/app_button.dart';

class BookingManagementScreen extends StatelessWidget {
  const BookingManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminProvider>(context);
    final dateFormat = DateFormat('MMM d, yyyy');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => provider.refreshData(),
          ),
        ],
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
                      labelText: 'Search bookings',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onChanged: (value) {
                      // Implement search functionality
                    },
                  ),
                ),
                const SizedBox(width: 8),
                PopupMenuButton<BookingFilter>(
                  icon: const Icon(Icons.filter_alt),
                  onSelected: (filter) => provider.setBookingFilter(filter),
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: BookingFilter.all,
                      child: Text('All Bookings'),
                    ),
                    const PopupMenuItem(
                      value: BookingFilter.upcoming,
                      child: Text('Upcoming'),
                    ),
                    const PopupMenuItem(
                      value: BookingFilter.past,
                      child: Text('Past'),
                    ),
                    const PopupMenuItem(
                      value: BookingFilter.cancelled,
                      child: Text('Cancelled'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (provider.isLoading)
            const Center(child: CircularProgressIndicator())
          else
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => provider.refreshData(),
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: provider.bookings.length,
                  itemBuilder: (context, index) {
                    final booking = provider.bookings[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Booking #${booking.id}',
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                Chip(
                                  label: Text(
                                    booking.status.toUpperCase(),
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                  backgroundColor: _getStatusColor(booking.status),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text('Date: ${dateFormat.format(booking.date)}'),
                            const SizedBox(height: 16),
                            AppButton(
                              text: 'Update Status',
                              onPressed: () => _showStatusUpdateDialog(context, booking, provider),
                              width: double.infinity,
                            ),
                            if (index == provider.bookings.length - 1 &&
                                provider.hasMoreBookings)
                              Center(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  child: provider.isLoadingMore
                                      ? const CircularProgressIndicator()
                                      : TextButton(
                                          onPressed: () => provider.loadMoreBookings(),
                                          child: const Text('Load More'),
                                        ),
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
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      case 'pending':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  Future<void> _showStatusUpdateDialog(
      BuildContext context, Booking booking, AdminProvider provider) async {
    final newStatus = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Booking Status'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _StatusOption(
              status: 'confirmed',
              color: Colors.green,
              currentStatus: booking.status,
            ),
            _StatusOption(
              status: 'cancelled',
              color: Colors.red,
              currentStatus: booking.status,
            ),
            _StatusOption(
              status: 'pending',
              color: Colors.orange,
              currentStatus: booking.status,
            ),
          ],
        ),
      ),
    );

    if (newStatus != null && newStatus != booking.status) {
      final updatedBooking = Booking(
        id: booking.id,
        date: booking.date,
        status: newStatus,
      );

      final success = await provider.updateBookingStatus(updatedBooking);

      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Status updated to ${newStatus.toUpperCase()}'),
            backgroundColor: _getStatusColor(newStatus),
          ),
        );
      }
    }
  }
}

class _StatusOption extends StatelessWidget {
  final String status;
  final Color color;
  final String currentStatus;

  const _StatusOption({
    required this.status,
    required this.color,
    required this.currentStatus,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
      ),
      title: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: status == currentStatus ? color : null,
          fontWeight: status == currentStatus ? FontWeight.bold : null,
        ),
      ),
      onTap: () => Navigator.pop(context, status),
    );
  }
}