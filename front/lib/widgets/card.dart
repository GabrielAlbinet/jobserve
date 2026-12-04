import 'package:material_ui/material_ui.dart' hide Card;

class Card extends StatelessWidget {
  final String title;
  final String subtitle;
  final String badge;
  final Color color;
  final int offerCount;
  final int? score;
  final VoidCallback? onTap;

  const Card({
    super.key,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.color,
    this.offerCount = 0,
    this.score,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final score = this.score;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: color, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(color: Colors.black38),
                    ),
                  ],
                ),
              ),
              if (score != null) ...[
                Text(
                  '$score/10',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 12),
              ],
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}