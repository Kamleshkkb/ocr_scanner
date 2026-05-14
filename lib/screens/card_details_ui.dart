import 'package:flutter/material.dart';
import 'package:orc_project/utils/helper.dart';

class CardDetailsWidget extends StatelessWidget {
  final String cardNumber;
  final String expiryDate;
  final String? cardHolderName;

  const CardDetailsWidget({
    super.key,
    required this.cardNumber,
    required this.expiryDate,
    this.cardHolderName,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Card Details",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            _buildDetailRow(
              title: "Card Number",
              value: Helper.maskNumber(cardNumber),
            ),

            const SizedBox(height: 12),

            _buildDetailRow(
              title: "Expire Date",
              value: expiryDate,
            ),

            if (cardHolderName != null &&
                cardHolderName!.trim().isNotEmpty) ...[
              const SizedBox(height: 12),

              _buildDetailRow(
                title: "Card Holder Name",
                value: cardHolderName!,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required String title,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          value,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  String _formatCardNumber(String number) {
    final cleaned = number.replaceAll(' ', '');

    return cleaned.replaceAllMapped(
      RegExp(r'.{4}'),
      (match) => '${match.group(0)} ',
    ).trim();
  }
}