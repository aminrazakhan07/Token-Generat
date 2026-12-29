import 'package:flutter/material.dart';

class ResetAddBar extends StatelessWidget {
  final bool canReset;
  final VoidCallback onReset;
  final VoidCallback onAddTokens;

  const ResetAddBar({
    super.key,
    required this.canReset,
    required this.onReset,
    required this.onAddTokens,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Text(
              canReset
                  ? 'All sold — Reset unlocked (Date reset ya Add Token)'
                  : 'Reset locked (jab tak tokens baqi hain, reset band hai)',
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: canReset ? onReset : null,
                    child: const Text('Reset (Sold = 0)'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onAddTokens,
                    child: const Text('Add Token'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
