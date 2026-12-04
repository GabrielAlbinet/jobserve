import 'package:material_ui/material_ui.dart' hide Card;
import 'card.dart';

class SearchColumn extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 12),
        Expanded(child: ListView(children: cards)),
      ],
    );
  }
}