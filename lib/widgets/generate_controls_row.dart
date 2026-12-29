import 'package:flutter/material.dart';

class GenerateControlsRow extends StatelessWidget {
  final int availableTokens;
  final bool asBundle;
  final TextEditingController countController;
  final ValueChanged<bool> onModeChanged;
  final VoidCallback onGenerateSingle;
  final void Function(int count) onGenerateBatch;

  const GenerateControlsRow({
    super.key,
    required this.availableTokens,
    required this.asBundle,
    required this.countController,
    required this.onModeChanged,
    required this.onGenerateSingle,
    required this.onGenerateBatch,
  });

  @override
  Widget build(BuildContext context) {
    final presets = [2, 4, 8, 20];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: availableTokens > 0 ? onGenerateSingle : null,
                      child: const Text('Generate Token (1)'),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 3,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: countController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Qty (2+)',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      ElevatedButton(
                        onPressed:
                            availableTokens > 0
                                ? () {
                                  final n =
                                      int.tryParse(
                                        countController.text.trim(),
                                      ) ??
                                      0;
                                  if (n > 0) onGenerateBatch(n);
                                }
                                : null,
                        child: const Text('Go'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              alignment: WrapAlignment.spaceBetween,
              children: [
                ...presets.map(
                  (p) => ActionChip(
                    label: Text('+$p'),
                    onPressed:
                        availableTokens > 0 ? () => onGenerateBatch(p) : null,
                  ),
                ),
                ChoiceChip(
                  label: Text(
                    asBundle ? 'Mode: 1 Bundle Token' : 'Mode: One-by-One',
                  ),
                  selected: asBundle,
                  onSelected: onModeChanged,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
