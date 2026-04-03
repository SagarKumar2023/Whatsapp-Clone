import 'package:whatsapp_app/models/user_model.dart';
import 'package:whatsapp_app/screens/auth/pages/login_page.dart';
import 'package:whatsapp_app/screens/auth/pages/user_info_page.dart';
import 'package:whatsapp_app/screens/auth/pages/verification_page.dart';
import 'package:whatsapp_app/screens/chat/pages/chat_page.dart';
import 'package:whatsapp_app/screens/chat/pages/profile_page.dart';
import 'package:whatsapp_app/screens/contact/pages/contact_page.dart';
import 'package:whatsapp_app/screens/home/pages/home_page.dart';
import 'package:whatsapp_app/screens/welcome/pages/welcome_page.dart';
import 'package:whatsapp_app/utils/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class Routes {

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.welcome:
        return MaterialPageRoute(
          builder: (context) => const WelcomePage(),
        );
      case RoutesName.login:
        return MaterialPageRoute(
          builder: (context) => const LoginPage(),
        );
      case RoutesName.verification:
        final Map args = settings.arguments as Map;
        return MaterialPageRoute(
          builder: (context) => VerificationPage(
            smsCodeId: args['smsCodeId'],
            phoneNumber: args['phoneNumber'],
          ),
        );
      case RoutesName.userInfo:
        final String? profileImageUrl = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (context) => UserInfoPage(
            profileImageUrl: profileImageUrl,
          ),
        );
      case RoutesName.home:
        return MaterialPageRoute(
          builder: (context) => const HomePage(),
        );
      case RoutesName.contact:
        return MaterialPageRoute(
          builder: (context) => const ContactPage(),
        );
      case RoutesName.chat:
        final UserModel user = settings.arguments as UserModel;
        return MaterialPageRoute(
          builder: (context) => ChatPage(user: user),
        );
      case RoutesName.profile:
        final UserModel user = settings.arguments as UserModel;
        return PageTransition(
          child: ProfilePage(user: user),
          type: PageTransitionType.fade,
          duration: const Duration(milliseconds: 800),
        );
      default:
        return MaterialPageRoute(
          builder: (context) {
            return const Scaffold(
              body: Center(
                child: Text('No Page Route Provided'),
              ),
            );
          },
        );
    }
  }

}