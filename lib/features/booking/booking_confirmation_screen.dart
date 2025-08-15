import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:wine_bubbles_now/data/models/booking.dart';

const _kPrimary = Color(0xFF7A0026);
const _kAccent = Color(0xFFD8C09D);
const _kBg = Color(0xFF0F0F0F);

class BookingConfirmationScreen extends StatelessWidget {
  final Booking booking;

  const BookingConfirmationScreen({Key? key, required this.booking}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dateFormatter = DateFormat('MMM dd, yyyy');

    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kPrimary,
        title: const Text(
          'Booking Confirmed',
          style: TextStyle(color: _kAccent, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: _kAccent),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: ListView(
          children: [
            const Icon(Icons.check_circle, color: _kAccent, size: 64),
            const SizedBox(height: 16),
            Center(
              child: Text(
                'Your booking is confirmed!',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: _kAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 32),

            _buildDetailRow('Date', dateFormatter.format(booking.date)),

            _buildDetailRow('Time', booking.time),

            _buildDetailRow('Guests', booking.numberOfGuests.toString()),

            if (booking.type.toLowerCase() == 'sommelier')
              _buildDetailRow('Sommelier Booked', 'Yes'),

            if (booking.addOns.isNotEmpty)
              _buildDetailRow(
                'Add-Ons',
                booking.addOns.map((a) => a.name).join(', '),
              ),

            if (booking.specialRequest.isNotEmpty)
              _buildDetailRow('Special Request', booking.specialRequest),

            const SizedBox(height: 16),
            Divider(color: _kAccent.withOpacity(0.3)),
            _buildDetailRow('Total', 'R${booking.totalAmount.toStringAsFixed(2)}', isBold: true),

            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _kPrimary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Back to Home',
                style: TextStyle(
                  color: _kAccent,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: const TextStyle(
              color: _kAccent,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: _kAccent,
                fontSize: 16,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
