import 'package:flutter/material.dart';
import '../models/token_state.dart';
import '../widgets/generate_controls_row.dart';
import '../widgets/reset_add_bar.dart';
import '../widgets/token_summary_card.dart';

class TokenHomePage extends StatefulWidget {
  const TokenHomePage({super.key});

  @override
  State<TokenHomePage> createState() => _TokenHomePageState();
}

class _TokenHomePageState extends State<TokenHomePage>
    with WidgetsBindingObserver {
  TokenState _state = TokenState(totalTokens: 125, soldTokens: 0);
  final TextEditingController _qtyController = TextEditingController(text: '6');
  bool _asBundle = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _syncDate();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _qtyController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _syncDate();
  }

  void _syncDate() {
    final synced = _state.syncWithDate(DateTime.now());
    if (!identical(synced, _state)) setState(() => _state = synced);
  }

  void _sell(int count, {required bool asBundle}) {
    _syncDate();
    setState(() => _state = _state.sellBatch(count: count, asBundle: asBundle));
  }

  Future<void> _showAddTokensDialog() async {
    final ctrl = TextEditingController(text: '25');
    final added = await showDialog<int>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            title: const Text('Add More Tokens'),
            content: TextField(
              controller: ctrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'Kitne tokens add karne hain?',
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed:
                    () =>
                        Navigator.pop(ctx, int.tryParse(ctrl.text.trim()) ?? 0),
                child: const Text('Add'),
              ),
            ],
          ),
    );
    if (added != null && added > 0) {
      setState(() => _state = _state.addTokens(added));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Token Counter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TokenSummaryCard(
              totalTokens: _state.totalTokens,
              availableTokens: _state.availableTokens,
              soldTokens: _state.soldTokens,
              activeDate: _state.activeDate,
            ),
            const SizedBox(height: 12),
            GenerateControlsRow(
              availableTokens: _state.availableTokens,
              asBundle: _asBundle,
              countController: _qtyController,
              onModeChanged: (v) => setState(() => _asBundle = v),
              onGenerateSingle: () => _sell(1, asBundle: false),
              onGenerateBatch: (count) => _sell(count, asBundle: _asBundle),
            ),
            const SizedBox(height: 12),
            ResetAddBar(
              canReset: _state.canReset,
              onReset:
                  () => setState(
                    () =>
                        _state = _state.resetForNewDay(
                          DateTime.now().add(const Duration(days: 1)),
                        ),
                  ),
              onAddTokens: _showAddTokensDialog,
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Card(
                child: ListView.builder(
                  itemCount: _state.recentIssued.length,
                  itemBuilder: (_, i) {
                    final item = _state.recentIssued[i];
                    return ListTile(
                      dense: true,
                      title: Text(item.label),
                      trailing: Text(
                        item.isBundle ? 'Bundle (${item.count})' : '1 Token',
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
