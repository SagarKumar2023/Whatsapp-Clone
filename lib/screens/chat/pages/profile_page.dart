import 'package:cached_network_image/cached_network_image.dart';
import 'package:whatsapp_app/l10n/app_localizations.dart';
import 'package:whatsapp_app/models/user_model.dart';
import 'package:whatsapp_app/screens/chat/widgets/custom_list_tile.dart';
import 'package:whatsapp_app/utils/color_utils.dart';
import 'package:whatsapp_app/utils/extension/custom_theme_extension.dart';
import 'package:whatsapp_app/utils/helper/last_seen_message.dart';
import 'package:whatsapp_app/widgets/custom_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:whatsapp_app/widgets/text_widget.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.user});

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: context.theme.profilePageBg,
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            delegate: SliverPersistentDelegate(user),
            pinned: true,
          ),
          // lets create a long list to make the content scrollable
          SliverToBoxAdapter(
            child: Column(
              children: [
                Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: Column(
                    children: [
                      Text(
                        user.username,
                        style: const TextStyle(fontSize: 24),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        user.phoneNumber,
                        style: TextStyle(
                          fontSize: 20,
                          color: context.theme.greyColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextWidget(
                        text: "${lang.lastSeen} ${lastSeenMessage(user.lastSeen)} ${lang.ago}",
                        fontSize: 14,
                        textColor:context.theme.greyColor
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          iconWithText(icon: Icons.call, text: lang.call),
                          iconWithText(icon: Icons.video_call, text: lang.video),
                          iconWithText(icon: Icons.search, text: lang.search),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  contentPadding: const EdgeInsets.only(left: 30),
                  title: TextWidget(
                    text: lang.usingWhatsApp,
                    fontSize: 14,
                    textColor: Colors.white,
                  ),
                  subtitle: TextWidget(
                    text: lang.date17February,
                    fontSize: 14,
                    textColor: context.theme.greyColor,
                  ),
                ),
                const SizedBox(height: 20),
                CustomListTile(
                  title: lang.muteNotification,
                  leading: Icons.notifications,
                  trailing: Switch(
                    value: false,
                    onChanged: (value) {},
                  ),
                ),
                 CustomListTile(
                  title: lang.customNotification,
                  leading: Icons.music_note,
                ),
                CustomListTile(
                  title: lang.mediaVisibility,
                  leading: Icons.photo,
                  trailing: Switch(
                    value: false,
                    onChanged: (value) {},
                  ),
                ),
                const SizedBox(height: 20),
                 CustomListTile(
                  title: 'Encryption',
                  subTitle:lang.encryptedVerifyMessage,
                  leading: Icons.lock,
                ),
                 CustomListTile(
                  title: lang.disappearingMessages,
                  subTitle: lang.off,
                  leading: Icons.timer,
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: CustomIconButton(
                    onPressed: () {},
                    icon: Icons.group,
                    background: ColorUtils.greenDark,
                    iconColor: Colors.white,
                  ),
                  title:TextWidget(
                    text: '${lang.createGroupWith} ${user.username}',
                    fontSize: 14,
                    textColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  contentPadding: const EdgeInsets.only(left: 25, right: 10),
                  leading: const Icon(
                    Icons.block,
                    color: Color(0xFFF15C6D),
                  ),
                  title: TextWidget(
                    text: '${lang.block} ${user.username}',
                    fontSize: 14,
                    textColor: Color(0xFFF15C6D),
                  ),
                ),
                ListTile(
                  contentPadding: const EdgeInsets.only(left: 25, right: 10),
                  leading: const Icon(
                    Icons.thumb_down,
                    color: Color(0xFFF15C6D),
                  ),
                  title: TextWidget(
                    text: '${lang.report} ${user.username}',
                    fontSize: 14,
                    textColor: Color(0xFFF15C6D),
                  ),

                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  iconWithText({required IconData icon, required String text}) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 30,
            color: ColorUtils.greenDark,
          ),
          const SizedBox(height: 10),
           TextWidget(
            text: text,
            fontSize: 14,
            textColor: ColorUtils.greenDark,
          ),
        ],
      ),
    );
  }
}

class SliverPersistentDelegate extends SliverPersistentHeaderDelegate {
  final UserModel user;

  final double maxHeaderHeight = 180;
  final double minHeaderHeight = kToolbarHeight + 20;
  final double maxImageSize = 130;
  final double minImageSize = 40;

  SliverPersistentDelegate(this.user);

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final size = MediaQuery.of(context).size;
    final percent = shrinkOffset / (maxHeaderHeight - 35);
    final percent2 = shrinkOffset / (maxHeaderHeight);
    final currentImageSize = (maxImageSize * (1 - percent)).clamp(
      minImageSize,
      maxImageSize,
    );
    final currentImagePosition = ((size.width / 2 - 65) * (1 - percent)).clamp(
      minImageSize,
      maxImageSize,
    );
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Container(
        color: Theme.of(context)
            .appBarTheme
            .backgroundColor!
            .withOpacity(percent2 * 2 < 1 ? percent2 * 2 : 1),
        child: Stack(
          children: [
            Positioned(
              top: MediaQuery.of(context).viewPadding.top + 15,
              left: currentImagePosition + 50,
              child: Text(
                user.username,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white.withOpacity(percent2),
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: MediaQuery.of(context).viewPadding.top + 5,
              child: BackButton(
                color:
                    percent2 > .3 ? Colors.white.withOpacity(percent2) : null,
              ),
            ),
            Positioned(
              right: 0,
              top: MediaQuery.of(context).viewPadding.top + 5,
              child: CustomIconButton(
                onPressed: () {},
                icon: Icons.more_vert,
                iconColor: percent2 > .3
                    ? Colors.white.withOpacity(percent2)
                    : Theme.of(context).textTheme.bodyMedium!.color,
              ),
            ),
            Positioned(
              left: currentImagePosition,
              top: MediaQuery.of(context).viewPadding.top + 5,
              bottom: 0,
              child: Hero(
                tag: 'profile',
                child: Container(
                  width: currentImageSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: CachedNetworkImageProvider(user.profileImageUrl),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  double get maxExtent => maxHeaderHeight;

  @override
  double get minExtent => minHeaderHeight;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
