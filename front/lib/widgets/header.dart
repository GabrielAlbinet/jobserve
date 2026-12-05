import 'package:material_ui/material_ui.dart';
import '../style_constants.dart';
import 'navbar.dart';

class AppHeader extends StatelessWidget {
  final int index;
  final void Function(int) onSelect;
  final VoidCallback onLogout;

  const AppHeader({
    super.key,
    required this.index,
    required this.onSelect,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: margin, vertical: 8),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 600;
          return Row(
            children: [
              InkWell(
                onTap: () => onSelect(0),
                child: const Text.rich(
                  TextSpan(
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    children: [
                      TextSpan(text: 'Job', style: TextStyle(color: blue)),
                      TextSpan(text: 'serve', style: TextStyle(color: green)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: margin),
              NavTab(
                label: 'Accueil',
                active: index == 0,
                onTap: () => onSelect(0),
              ),
              NavTab(
                label: 'Candidatures',
                active: index == 1,
                onTap: () => onSelect(1),
              ),
              const Spacer(),
              if (compact)
                IconButton(
                  onPressed: onLogout,
                  icon: const Icon(Icons.logout),
                )
              else
                OutlinedButton.icon(
                  onPressed: onLogout,
                  icon: const Icon(Icons.logout),
                  label: const Text('Se déconnecter'),
                ),
            ],
          );
        },
      ),
    );
  }
}