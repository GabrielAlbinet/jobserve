import 'package:material_ui/material_ui.dart';
import 'screens/dashboard.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        body: DashboardPage(),
      ),
    ),
  );
}