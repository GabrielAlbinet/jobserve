import 'package:material_ui/material_ui.dart' hide Card;

import 'card.dart';

class SearchColumn extends StatefulWidget {
  final String label;
  final Color color;
  final List<Card> cards;
  final List<String> badgeOptions;
  final bool filterByOfferCount;
  final Map<String, int Function(Card, Card)> sortOptions;

  const SearchColumn({
    super.key,
    required this.label,
    required this.color,
    required this.cards,
    this.badgeOptions = const [],
    this.filterByOfferCount = false,
    this.sortOptions = const {},
  });

  @override
  State<SearchColumn> createState() => _SearchColumnState();
}

class _SearchColumnState extends State<SearchColumn> {
  final controller = TextEditingController();
  final selectedBadges = <String>{};
  int minOffers = 0;
  String? selectedSort;
  late List<Card> shown;

  @override
  void initState() {
    super.initState();
    shown = widget.cards;
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void applyFilters() {
    final query = controller.text.toLowerCase();

    shown = widget.cards.where((card) {
      final matchesText =
          card.title.toLowerCase().contains(query) ||
          card.subtitle.toLowerCase().contains(query);
      final matchesBadge =
          selectedBadges.isEmpty || selectedBadges.contains(card.badge);
      final matchesCount = card.offerCount >= minOffers;
      return matchesText && matchesBadge && matchesCount;
    }).toList();

    final compare = widget.sortOptions[selectedSort];
    if (compare != null) {
      shown.sort(compare);
    }
  }

  void update(StateSetter setSheetState, VoidCallback change) {
    setSheetState(change);
    setState(applyFilters);
  }

  Widget buildSection(String title, Widget content) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          content,
        ],
      ),
    );
  }

  Widget buildSortFilter(StateSetter setSheetState) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final option in widget.sortOptions.keys)
          FilterChip(
            label: Text(option),
            selected: selectedSort == option,
            onSelected: (selected) {
              update(setSheetState, () {
                selectedSort = selected ? option : null;
              });
            },
          ),
      ],
    );
  }

  Widget buildBadgeFilter(StateSetter setSheetState) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final badge in widget.badgeOptions)
          FilterChip(
            label: Text(badge),
            selected: selectedBadges.contains(badge),
            onSelected: (selected) {
              update(setSheetState, () {
                if (selected) {
                  selectedBadges.add(badge);
                } else {
                  selectedBadges.remove(badge);
                }
              });
            },
          ),
      ],
    );
  }

  Widget buildCountFilter(StateSetter setSheetState) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        children: [
          const Text(
            "Nombre d'offres minimum",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.remove),
            onPressed: minOffers == 0
                ? null
                : () => update(setSheetState, () => minOffers--),
          ),
          Text('$minOffers'),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => update(setSheetState, () => minOffers++),
          ),
        ],
      ),
    );
  }

  void openFilters() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        'Filtres',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          update(setSheetState, () {
                            selectedBadges.clear();
                            minOffers = 0;
                            selectedSort = null;
                          });
                        },
                        child: const Text('Réinitialiser'),
                      ),
                    ],
                  ),
                  if (widget.sortOptions.isNotEmpty)
                    buildSection('Trier par', buildSortFilter(setSheetState)),
                  if (widget.badgeOptions.isNotEmpty)
                    buildSection(
                      'Statut de la candidature',
                      buildBadgeFilter(setSheetState),
                    ),
                  if (widget.filterByOfferCount) buildCountFilter(setSheetState),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(
            color: widget.color,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                onSubmitted: (_) => setState(applyFilters),
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: widget.color, width: 1.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: widget.color, width: 1.5),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            OutlinedButton(
              onPressed: openFilters,
              child: const Text('Filtres'),
            ),
            const SizedBox(width: 12),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: widget.color),
              onPressed: () => setState(applyFilters),
              child: const Text('Rechercher'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(child: ListView(children: shown)),
      ],
    );
  }
}