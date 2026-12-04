import 'package:material_ui/material_ui.dart';
import 'screens/app_frame.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Jobserve',
      home: AppFrame(),
    );
  }
}