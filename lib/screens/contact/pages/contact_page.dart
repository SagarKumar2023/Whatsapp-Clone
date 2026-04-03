import 'package:whatsapp_app/l10n/app_localizations.dart';
import 'package:whatsapp_app/models/user_model.dart';
import 'package:whatsapp_app/screens/contact/controller/contacts_controller.dart';
import 'package:whatsapp_app/screens/contact/widget/contact_card.dart';
import 'package:whatsapp_app/utils/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:whatsapp_app/utils/color_utils.dart';
import 'package:whatsapp_app/utils/extension/custom_theme_extension.dart';
import 'package:whatsapp_app/widgets/custom_icon_button.dart';
import 'package:whatsapp_app/widgets/text_widget.dart';


class ContactPage extends ConsumerWidget {
  const ContactPage({super.key});

  shareSmsLink(phoneNumber) async {
    Uri sms = Uri.parse(
      "sms:$phoneNumber?body=Let's chat on WhatsApp! it's a fast, simple, and secure app we can call each other for free. Get it at https://whatsapp.com/dl/",
    );
    if (await launchUrl(sms)) {
    } else {}
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget(
              text: lang.selectContact,
              maxLines: 1,
              fontSize: 14,
              textColor: Colors.white,
            ),

            const SizedBox(height: 3),
            ref.watch(contactsControllerProvider).when(
              data: (allContacts) {
                return TextWidget(
                  text:"${allContacts[0].length} contact${allContacts[0].length == 1 ? '' : 's'}",
                  fontSize: 12,
                  textColor: Colors.white,
                );
              },
              error: (e, t) {
                return const SizedBox();
              },
              loading: () {
                return TextWidget(
                  text: lang.counting,
                  maxLines: 1,
                  fontSize: 14,
                  textColor: Colors.white,
                );
              },
            ),
          ],
        ),
        actions: [
          CustomIconButton(onPressed: () {}, icon: Icons.search),
          CustomIconButton(onPressed: () {}, icon: Icons.more_vert),
        ],
      ),
      body: ref.watch(contactsControllerProvider).when(
        data: (allContacts) {
          return ListView.builder(
            itemCount: allContacts[0].length + allContacts[1].length,
            itemBuilder: (context, index) {
              late UserModel firebaseContacts;
              late UserModel phoneContacts;

              if (index < allContacts[0].length) {
                firebaseContacts = allContacts[0][index];
              } else {
                phoneContacts = allContacts[1][index - allContacts[0].length];
              }
              return index < allContacts[0].length
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (index == 0)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              myListTile(
                                leading: Icons.group,
                                text: lang.newGroup,
                              ),
                              myListTile(
                                leading: Icons.contacts,
                                text: lang.newContact,
                                trailing: Icons.qr_code,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                child: TextWidget(
                                  text: lang.contactsOnWhatsApp,
                                  maxLines: 1,
                                  fontSize: 14,
                                  textColor: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ContactCard(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              RoutesName.chat,
                              arguments: firebaseContacts,
                            );
                          },
                          contactSource: firebaseContacts,
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (index == allContacts[0].length)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            child: Text(
                              'Invite to WhatsApp',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: context.theme.greyColor,
                              ),
                            ),
                          ),
                        ContactCard(
                          contactSource: phoneContacts,
                          onTap: () => shareSmsLink(phoneContacts.phoneNumber),
                        )
                      ],
                    );
            },
          );
        },
        error: (e, t) {
          return null;
        },
        loading: () {
          return Center(
            child: CircularProgressIndicator(
              color: context.theme.authAppbarTextColor,
            ),
          );
        },
      ),
    );
  }

  ListTile myListTile({
    required IconData leading,
    required String text,
    IconData? trailing,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.only(top: 10, left: 20, right: 10),
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: ColorUtils.greenDark,
        child: Icon(
          leading,
          color: Colors.white,
        ),
      ),
      title: TextWidget(
        text: text,
        maxLines: 1,
        fontSize: 16,
        textColor: Colors.white,
        fontWeight: FontWeight.w500,
      ),
      trailing: Icon(
        trailing,
        color: ColorUtils.greyDark,
      ),
    );
  }
}