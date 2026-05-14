import 'package:flutter/material.dart';

class PassbookDetailsWidget extends StatelessWidget {
  final String accountNumber;
  final String accountHolderName;
  final String? ifscCode;

  const PassbookDetailsWidget({
    super.key,
    required this.accountNumber,
    required this.accountHolderName,
    this.ifscCode,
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
              "Passbook Details",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            _buildDetailRow(
              title: "Account Number",
              value: accountNumber,
            ),

            const SizedBox(height: 12),

            _buildDetailRow(
              title: "Account Holder Name",
              value: accountHolderName,
            ),

            if (ifscCode != null &&
                ifscCode!.trim().isNotEmpty) ...[
              const SizedBox(height: 12),

              _buildDetailRow(
                title: "IFSC Code",
                value: ifscCode!,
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

  
}