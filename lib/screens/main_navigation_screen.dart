import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/vpn_provider.dart';
import 'screens/main_navigation_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MobVpnApp());
}

class MobVpnApp extends StatelessWidget {
  const MobVpnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => VpnProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'MobVpn',
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF080D18),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFF168BFF),
            secondary: Color(0xFF42B7FF),
          ),
        ),
        home: const Directionality(
          textDirection: TextDirection.rtl,
          child: MainNavigationScreen(),
        ),
      ),
    );
  }
}
