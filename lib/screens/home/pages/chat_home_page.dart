// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:whatsapp_app/screens/chat/controller/chat_controller.dart';
// import 'package:whatsapp_app/utils/routes/route_name.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:intl/intl.dart';
// import 'package:whatsapp_app/utils/extension/custom_theme_extension.dart';
// import 'package:whatsapp_app/models/last_message_model.dart';
// import 'package:whatsapp_app/models/user_model.dart';
// import 'package:whatsapp_app/utils/color_utils.dart';
//
// class ChatHomePage extends ConsumerWidget {
//   const ChatHomePage({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return Scaffold(
//       body: StreamBuilder<List<LastMessageModel>>(
//         stream: ref.watch(chatControllerProvider).getAllLastMessageList(),
//         builder: (_, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(
//               child: CircularProgressIndicator(
//                 color: ColorUtils.greenDark,
//               ),
//             );
//           }
//           return ListView.builder(
//             itemCount: snapshot.data!.length,
//             shrinkWrap: true,
//             itemBuilder: (context, index) {
//               final lastMessageData = snapshot.data![index];
//               return ListTile(
//                 onTap: () {
//                   Navigator.pushNamed(
//                     context,
//                     RoutesName.chat,
//                     arguments: UserModel(
//                       username: lastMessageData.username,
//                       uid: lastMessageData.contactId,
//                       profileImageUrl: lastMessageData.profileImageUrl,
//                       active: true,
//                       lastSeen: 0,
//                       phoneNumber: '0',
//                       groupId: [],
//                     ),
//                   );
//                 },
//                 title: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(lastMessageData.username),
//                     Text(
//                       DateFormat.Hm().format(lastMessageData.timeSent),
//                       style: TextStyle(
//                         fontSize: 13,
//                         color: context.theme.greyColor,
//                       ),
//                     ),
//                   ],
//                 ),
//                 subtitle: Padding(
//                   padding: const EdgeInsets.only(top: 3),
//                   child: Text(
//                     lastMessageData.lastMessage,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(color: context.theme.greyColor),
//                   ),
//                 ),
//                 leading: CircleAvatar(
//                   backgroundImage: CachedNetworkImageProvider(
//                     lastMessageData.profileImageUrl,
//                   ),
//                   radius: 24,
//                 ),
//               );
//             },
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.pushNamed(context, RoutesName.contact);
//         },
//         child: const Icon(Icons.chat),
//       ),
//     );
//   }
// }

import 'package:cached_network_image/cached_network_image.dart';
import 'package:whatsapp_app/screens/chat/controller/chat_controller.dart';
import 'package:whatsapp_app/utils/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_app/l10n/app_localizations.dart';
import 'package:whatsapp_app/widgets/text_widget.dart';
import 'package:intl/intl.dart';
import 'package:whatsapp_app/utils/extension/custom_theme_extension.dart';
import 'package:whatsapp_app/models/last_message_model.dart';
import 'package:whatsapp_app/models/user_model.dart';
import 'package:whatsapp_app/utils/color_utils.dart';

class ChatHomePage extends ConsumerWidget {
  const ChatHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = AppLocalizations.of(context)!;

    return Scaffold(
      body: StreamBuilder<List<LastMessageModel>>(
        stream: ref.watch(chatControllerProvider).getAllLastMessageList(),
        builder: (_, snapshot) {
          /// Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: ColorUtils.greenDark,
              ),
            );
          }

          /// Error
          if (snapshot.hasError) {
            return Center(
              child: TextWidget(
                text: lang.somethingWentWrong,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            );
          }

          /// Empty chat list
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: TextWidget(
                text: lang.noChatsFound,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            );
          }

          final chatList = snapshot.data!;

          return ListView.builder(
            itemCount: chatList.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final lastMessageData = chatList[index];

              return ListTile(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    RoutesName.chat,
                    arguments: UserModel(
                      username: lastMessageData.username,
                      uid: lastMessageData.contactId,
                      profileImageUrl:
                      lastMessageData.profileImageUrl,
                      active: true,
                      lastSeen: 0,
                      phoneNumber: '0',
                      groupId: [],
                    ),
                  );
                },

                title: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: TextWidget(
                        text: lastMessageData.username,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        maxLines: 1,
                      ),
                    ),
                    TextWidget(
                      text: DateFormat.Hm()
                          .format(lastMessageData.timeSent),
                      fontSize: 13,
                      textColor: context.theme.greyColor,
                    ),
                  ],
                ),

                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: TextWidget(
                    text: lastMessageData.lastMessage,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textColor: context.theme.greyColor,
                  ),
                ),

                leading: CircleAvatar(
                  radius: 24,
                  backgroundImage:
                  CachedNetworkImageProvider(
                    lastMessageData.profileImageUrl,
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(
            context,
            RoutesName.contact,
          );
        },
        child: const Icon(Icons.chat),
      ),
    );
  }
}