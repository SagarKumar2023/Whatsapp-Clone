import 'package:whatsapp_app/l10n/app_localizations.dart';
import 'package:whatsapp_app/utils/extension/custom_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:whatsapp_app/widgets/text_widget.dart';

class ShowDateCard extends StatelessWidget {
  const ShowDateCard({Key? key, required this.date}) : super(key: key);

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: context.theme.receiverChatCardBg,
        borderRadius: BorderRadius.circular(10),
      ),

      child: TextWidget(
        text: DateFormat.yMMMd().format(date),
        fontSize: 14,
        textColor: Colors.white,
      ),
    );
  }
}
