import 'package:material_ui/material_ui.dart';

import '../models/application.dart';
import '../style_constants.dart';

class ApplicationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String status;
  final VoidCallback onTap;
  final ValueChanged<String> onStatusChanged;

  const ApplicationCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.onTap,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    final statuses = applicationStatuses
        .where((option) => option != noApplication)
        .toList();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: blue, width: 1.5),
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: blue,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: DropdownButton<String>(
                  value: status,
                  isDense: true,
                  underline: const SizedBox.shrink(),
                  dropdownColor: blue,
                  iconEnabledColor: Colors.white,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                  items: [
                    for (final option in statuses)
                      DropdownMenuItem(value: option, child: Text(option)),
                  ],
                  onChanged: (option) {
                    if (option != null) {
                      onStatusChanged(option);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}