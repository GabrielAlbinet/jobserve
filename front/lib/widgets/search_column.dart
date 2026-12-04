import 'package:material_ui/material_ui.dart' hide Card;
import 'card.dart';

class SearchColumn extends StatefulWidget {
  final String label;
  final Color color;
  final List<Card> cards;
  final List<String> badgeOptions;
  final bool filterByOfferCount;

  const SearchColumn({
    super.key,
    required this.label,
    required this.color,
    required this.cards,
    this.badgeOptions = const [],
    this.filterByOfferCount = false,
  });

  @override
  State<SearchColumn> createState() => _SearchColumnState();
}

class _SearchColumnState extends State<SearchColumn> {
  final controller = TextEditingController();
  final selectedBadges = <String>{};
  int minOffers = 0;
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
    final text = controller.text.toLowerCase();
    setState(() {
      shown = widget.cards.where((card) {
        final matchesText = card.title.toLowerCase().contains(text) ||
            card.subtitle.toLowerCase().contains(text);
        final matchesBadge =
            selectedBadges.isEmpty || selectedBadges.contains(card.badge);
        final matchesCount = card.offerCount >= minOffers;
        return matchesText && matchesBadge && matchesCount;
      }).toList();
    });
  }

  Widget buildBadgeFilter(StateSetter setSheetState) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: widget.badgeOptions.map((badge) {
        return FilterChip(
          label: Text(badge),
          selected: selectedBadges.contains(badge),
          onSelected: (value) {
            setSheetState(() {
              if (value) {
                selectedBadges.add(badge);
              } else {
                selectedBadges.remove(badge);
              }
            });
            applyFilters();
          },
        );
      }).toList(),
    );
  }

  Widget buildCountFilter(StateSetter setSheetState) {
    return Row(
      children: [
        const Text("Nombre d'offres minimum"),
        const Spacer(),
        IconButton(
          onPressed: minOffers == 0
              ? null
              : () {
                  setSheetState(() {
                    minOffers--;
                  });
                  applyFilters();
                },
          icon: const Icon(Icons.remove),
        ),
        Text('$minOffers', style: const TextStyle(fontSize: 16)),
        IconButton(
          onPressed: () {
            setSheetState(() {
              minOffers++;
            });
            applyFilters();
          },
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }

  void openFilters() {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Filtres',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  if (widget.badgeOptions.isNotEmpty)
                    buildBadgeFilter(setSheetState),
                  if (widget.filterByOfferCount) buildCountFilter(setSheetState),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () {
                      setSheetState(() {
                        selectedBadges.clear();
                        minOffers = 0;
                      });
                      applyFilters();
                    },
                    child: const Text('Réinitialiser'),
                  ),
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
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: widget.color, width: 1.5),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: widget.color,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                onSubmitted: (_) => applyFilters(),
                decoration: InputDecoration(
                  hintText: 'Rechercher',
                  enabledBorder: border,
                  focusedBorder: border,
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
              onPressed: applyFilters,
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