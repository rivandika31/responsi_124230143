import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/favorite_db.dart';
import 'utils/shared_prefs.dart';
import 'utils/styles.dart';
import 'providers/auth_provider.dart';
import 'providers/restaurant_provider.dart';
import 'providers/detail_provider.dart';
import 'providers/favorite_provider.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FavoriteDB.init();
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => RestaurantProvider()),
        ChangeNotifierProvider(create: (_) => DetailProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
      ],
      child: MaterialApp(
        title: 'Restaurant App',
        theme: AppTheme.light(),
        home: const Root(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}


class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  String? username;

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    final u = await SharedPref.getUsername();
    final isLogin = await SharedPref.getLoginStatus();
    setState(() {
      username = (isLogin == true) ? u : null;
    });
  }


  @override
  Widget build(BuildContext context) {
    if (username == null) return const LoginPage();
    return const HomePage();
  }
}