import 'package:flutter/material.dart';
import 'package:whatsapp_app/l10n/app_localizations.dart';
import 'package:whatsapp_app/widgets/text_widget.dart';

class StatusHomePage extends StatelessWidget {
  const StatusHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    return Scaffold(
      body: Center(
        child: TextWidget(
          text: lang.statusHomePage,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.edit),
      ),
    );
  }
}