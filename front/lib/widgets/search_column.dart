import 'package:material_ui/material_ui.dart' hide Card;
import 'card.dart';

class SearchColumn extends StatefulWidget {
  final String label;
  final Color color;
  final List<Card> cards;

  const SearchColumn({
    super.key,
    required this.label,
    required this.color,
    required this.cards,
  });

  @override
  State<SearchColumn> createState() => _SearchColumnState();
}

class _SearchColumnState extends State<SearchColumn> {
  final controller = TextEditingController();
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

  void search() {
    final text = controller.text.toLowerCase();
    setState(() {
      shown = widget.cards.where((card) {
        return card.title.toLowerCase().contains(text) ||
            card.subtitle.toLowerCase().contains(text);
      }).toList();
    });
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
                onSubmitted: (_) => search(),
                decoration: InputDecoration(
                  hintText: 'Rechercher',
                  enabledBorder: border,
                  focusedBorder: border,
                ),
              ),
            ),
            const SizedBox(width: 12),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: widget.color),
              onPressed: search,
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