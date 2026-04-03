import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_app/l10n/app_localizations.dart';
import 'package:whatsapp_app/widgets/text_widget.dart';
import 'package:whatsapp_app/widgets/custom_icon_button.dart';
import 'package:whatsapp_app/screens/auth/controller/auth_controller.dart';
import 'package:whatsapp_app/screens/home/pages/call_home_page.dart';
import 'package:whatsapp_app/screens/home/pages/chat_home_page.dart';
import 'package:whatsapp_app/screens/home/pages/status_home_page.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  late Timer timer;

  void updateUserPresence() {
    ref.read(authControllerProvider).updateUserPresence();
  }

  @override
  void initState() {
    super.initState();
    updateUserPresence();
    timer = Timer.periodic(
      const Duration(minutes: 1),
          (timer) => setState(() {}),
    );
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: TextWidget(
            text: lang.whatsApp,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
          elevation: 1,
          actions: [
            CustomIconButton(
              onPressed: () {},
              icon: Icons.search,
            ),
            CustomIconButton(
              onPressed: () {},
              icon: Icons.more_vert,
            ),
          ],
          bottom: TabBar(
            indicatorWeight: 3,
            labelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
            splashFactory: NoSplash.splashFactory,
            tabs: [
              Tab(text: lang.chats),
              Tab(text: lang.status),
              Tab(text: lang.calls),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ChatHomePage(),
            StatusHomePage(),
            CallHomePage(),
          ],
        ),
      ),
    );
  }
}