import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sm_clone_ziya/constants/text_constants.dart';
import 'package:sm_clone_ziya/screens/add_post_screen.dart';
import 'package:sm_clone_ziya/screens/signup_screen.dart';
import 'package:sm_clone_ziya/screens/feed_screen.dart';
import 'package:sm_clone_ziya/screens/login_screen.dart';
import 'package:sm_clone_ziya/view_models/addpost_viewmodel.dart';
import 'package:sm_clone_ziya/view_models/auth_viewmodel.dart';
import 'package:sm_clone_ziya/view_models/feed_viewmodel.dart';
import 'package:sm_clone_ziya/services/auth_service.dart';
import 'package:sm_clone_ziya/services/session_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await SessionService.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final isLoggedIn = SessionService.isLoggedIn;

    return MultiProvider(
      providers: [
        Provider(create: (_) => AuthService()),
        ChangeNotifierProvider(
          create: (ctx) => AuthViewModel(ctx.read<AuthService>()),
        ),
        ChangeNotifierProvider(create: (_) => FeedViewModel()),
        ChangeNotifierProvider(create: (_) => AddPostViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: TextConstants.darkBackground,
          primaryColor: TextConstants.primaryColor,
          colorScheme: ColorScheme.dark(secondary: TextConstants.accentColor),
        ),
        routes: {
          TextConstants.routeLogin: (context) => LoginScreen(),
          TextConstants.routeSignup: (context) => SignupScreen(),
          TextConstants.routeFeed: (context) => FeedScreen(),
          TextConstants.routeAddPost: (context) => AddPostScreen(),
        },
        home: (user != null && isLoggedIn) ? FeedScreen() : LoginScreen(),
      ),
    );
  }
}
