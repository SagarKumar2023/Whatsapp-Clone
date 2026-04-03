import 'package:whatsapp_app/l10n/app_localizations.dart';
import 'package:whatsapp_app/utils/extension/custom_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:whatsapp_app/widgets/text_widget.dart';

class YellowCard extends StatelessWidget {
  const YellowCard({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 30,
      ),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: context.theme.yellowCardBgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextWidget(
        text: lang.encryptedChatMessage,
        maxLines: 1,
        fontSize: 13,
        textColor:context.theme.yellowCardTextColor,
      ),
    );
  }
}
