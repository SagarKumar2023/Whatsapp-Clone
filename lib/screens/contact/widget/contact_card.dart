import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:whatsapp_app/l10n/app_localizations.dart';
import 'package:whatsapp_app/models/user_model.dart';
import 'package:whatsapp_app/utils/color_utils.dart';
import 'package:whatsapp_app/utils/extension/custom_theme_extension.dart';
import 'package:whatsapp_app/widgets/text_widget.dart';


class ContactCard extends StatelessWidget {
  const ContactCard({
    super.key,
    required this.contactSource,
    required this.onTap,
  });

  final UserModel contactSource;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.only(
        left: 20,
        right: 10,
      ),
      leading: CircleAvatar(
        backgroundColor: context.theme.greyColor!.withOpacity(.3),
        radius: 20,
        backgroundImage: contactSource.profileImageUrl.isNotEmpty
            ? CachedNetworkImageProvider(contactSource.profileImageUrl)
            : null,
        child: contactSource.profileImageUrl.isEmpty
            ? const Icon(
          Icons.person,
          size: 30,
          color: Colors.white,
        )
            : null,
      ),
      title: TextWidget(
        text: (contactSource.username).trim().isNotEmpty
            ? contactSource.username
            : (contactSource.phoneNumber.isNotEmpty
            ? contactSource.phoneNumber
            : 'Unknown User'),
        fontSize: 16,
        fontWeight: FontWeight.w500,
        maxLines: 1,
      ),
      subtitle: contactSource.uid.isNotEmpty
          ? TextWidget(
        text: lang.usingWhatsApp,
        textColor: context.theme.greyColor,
        fontWeight: FontWeight.w600,
        maxLines: 1,
      )
          : null,
      trailing: contactSource.uid.isEmpty
          ? TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          foregroundColor: ColorUtils.greenDark,
        ),
        child: TextWidget(
          text: lang.invite,
          textColor: ColorUtils.greenDark,
          fontWeight: FontWeight.w600,
        ),
      )
          : null,
    );
  }
}

