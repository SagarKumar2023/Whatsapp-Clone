import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:whatsapp_app/l10n/app_localizations.dart';
import 'package:whatsapp_app/utils/color_utils.dart';
import 'package:whatsapp_app/utils/extension/custom_theme_extension.dart';
import 'package:whatsapp_app/widgets/text_widget.dart';

final localeProvider = StateProvider<Locale>((ref) {
  return const Locale('en');
});

class LanguageButton extends ConsumerWidget {
  const LanguageButton({super.key});

  void showBottomSheet(BuildContext context, WidgetRef ref) {
    final lang = AppLocalizations.of(context)!;
    final selectedLocale = ref.read(localeProvider);

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 4,
                width: 30,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(.4),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                  const SizedBox(width: 10),
                  TextWidget(
                    text: lang.appLanguage,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    textColor: ColorUtils.backgroundLight,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Divider(
                thickness: .5,
                color: Colors.grey.withOpacity(.3),
              ),
              RadioListTile<String>(
                tileColor: Colors.transparent,
                radioBackgroundColor: WidgetStatePropertyAll(Colors.transparent),
                value: 'en',
                groupValue: selectedLocale.languageCode,
                onChanged: (value) {
                  ref.read(localeProvider.notifier).state = const Locale('en');
                  Navigator.pop(context);
                },
                activeColor: ColorUtils.greenDark,
                title: const Text('English'),
                subtitle: Text(
                  "(Phone's language)",
                  style: TextStyle(
                    color: context.theme.greyColor,
                  ),
                ),
              ),
              RadioListTile<String>(
                tileColor: Colors.transparent,
                radioBackgroundColor: WidgetStatePropertyAll(Colors.transparent),
                value: 'hi',
                groupValue: selectedLocale.languageCode,
                onChanged: (value) {
                  ref.read(localeProvider.notifier).state = const Locale('hi');
                  Navigator.pop(context);
                },
                activeColor: ColorUtils.greenDark,
                title: const Text('हिन्दी'),
                subtitle: Text(
                  "Hindi",
                  style: TextStyle(
                    color: context.theme.greyColor,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);

    return Material(
      color: context.theme.langBgColor,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: () => showBottomSheet(context, ref),
        borderRadius: BorderRadius.circular(20),
        splashFactory: NoSplash.splashFactory,
        highlightColor: context.theme.langHightlightColor,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.language,
                color: ColorUtils.greenDark,
              ),
              const SizedBox(width: 10),
              TextWidget(
                text: locale.languageCode == 'hi' ? 'हिन्दी' : 'English',
                fontSize: 14,
                fontWeight: FontWeight.w500,
                textColor: ColorUtils.greenDark,
              ),
              const SizedBox(width: 10),
              const Icon(
                Icons.keyboard_arrow_down,
                color: ColorUtils.greenDark,
              ),
            ],
          ),
        ),
      ),
    );
  }
}