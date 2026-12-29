class IssuedToken {
  final String label;
  final int count;
  final bool isBundle;

  const IssuedToken({
    required this.label,
    required this.count,
    required this.isBundle,
  });
}

class TokenState {
  final int totalTokens;
  final int soldTokens;
  final DateTime activeDate;
  final List<IssuedToken> recentIssued;

  TokenState({
    required this.totalTokens,
    required this.soldTokens,
    DateTime? activeDate,
    this.recentIssued = const [],
  }) : activeDate = _dateOnly(activeDate ?? DateTime.now());

  int get availableTokens => totalTokens - soldTokens;
  bool get canReset => availableTokens <= 0;

  static DateTime _dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  TokenState syncWithDate(DateTime now) {
    final today = _dateOnly(now);
    if (!today.isAfter(activeDate)) return this;
    return TokenState(
      totalTokens: totalTokens,
      soldTokens: 0,
      activeDate: today,
      recentIssued: const [],
    );
  }

  TokenState sellBatch({required int count, required bool asBundle}) {
    if (count <= 0 || availableTokens <= 0) return this;
    final actual = count > availableTokens ? availableTokens : count;
    final startNo = soldTokens + 1;
    final endNo = soldTokens + actual;

    final List<IssuedToken> newItems =
        asBundle
            ? [
              IssuedToken(
                label: actual == 1 ? '#$startNo' : 'BUNDLE #$startNo-$endNo',
                count: actual,
                isBundle: actual > 1,
              ),
            ]
            : [
              for (int n = startNo; n <= endNo; n++)
                IssuedToken(label: '#$n', count: 1, isBundle: false),
            ];

    return TokenState(
      totalTokens: totalTokens,
      soldTokens: endNo,
      activeDate: activeDate,
      recentIssued: [...newItems.reversed, ...recentIssued].take(12).toList(),
    );
  }

  TokenState resetForNewDay(DateTime now) {
    if (!canReset) return this;
    return TokenState(
      totalTokens: totalTokens,
      soldTokens: 0,
      activeDate: _dateOnly(now),
      recentIssued: const [],
    );
  }

  TokenState addTokens(int extra) {
    if (extra <= 0) return this;
    return TokenState(
      totalTokens: totalTokens + extra,
      soldTokens: soldTokens,
      activeDate: activeDate,
      recentIssued: recentIssued,
    );
  }
}
