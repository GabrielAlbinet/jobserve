import 'package:material_ui/material_ui.dart';
import '../widgets/header.dart';
import 'applications.dart';
import 'dashboard.dart';

class AppFrame extends StatefulWidget {
  final VoidCallback onLogout;

  const AppFrame({super.key, required this.onLogout});

  @override
  State<AppFrame> createState() => _AppFrameState();
}

class _AppFrameState extends State<AppFrame> {
  int index = 0;

  void select(int newIndex) {
    setState(() {
      index = newIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          AppHeader(
            index: index,
            onSelect: select,
            onLogout: widget.onLogout,
          ),
          Expanded(
            child: index == 0
                ? DashboardPage(onSeeApplications: () => select(1))
                : const ApplicationsPage(),
          ),
        ],
      ),
    );
  }
}