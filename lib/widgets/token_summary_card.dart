import 'package:flutter/material.dart';

class TokenSummaryCard extends StatelessWidget {
  final int totalTokens;
  final int availableTokens;
  final int soldTokens;
  final DateTime activeDate;

  const TokenSummaryCard({
    super.key,
    required this.totalTokens,
    required this.availableTokens,
    required this.soldTokens,
    required this.activeDate,
  });

  String get _formattedDate {
    final d = activeDate.day.toString().padLeft(2, '0');
    final m = activeDate.month.toString().padLeft(2, '0');
    return '$d-$m-${activeDate.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Text('Total Tokens: $totalTokens  |  Date: $_formattedDate'),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text('Available Token'),
                    const SizedBox(height: 4),
                    Text(
                      '$availableTokens',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    const Text('Sold Token'),
                    const SizedBox(height: 4),
                    Text(
                      '$soldTokens',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
