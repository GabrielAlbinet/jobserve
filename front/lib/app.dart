import 'package:material_ui/material_ui.dart';
import 'screens/app_frame.dart';
import 'screens/login.dart';

final navigatorKey = GlobalKey<NavigatorState>();

void openApp() {
  navigatorKey.currentState!.pushAndRemoveUntil(
    MaterialPageRoute(builder: (context) => AppFrame(onLogout: openLogin)),
    (route) => false,
  );
}

void openLogin() {
  navigatorKey.currentState!.pushAndRemoveUntil(
    MaterialPageRoute(
      builder: (context) => LoginPage(onAuthenticated: openApp),
    ),
    (route) => false,
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jobserve',
      navigatorKey: navigatorKey,
      home: LoginPage(onAuthenticated: openApp),
    );
  }
}