import 'package:flutter/material.dart';
import 'package:whatsapp_app/l10n/app_localizations.dart';
import 'package:whatsapp_app/widgets/custom_elevated_button.dart';
import 'package:whatsapp_app/screens/welcome/widgets/language_button.dart';
import 'package:whatsapp_app/utils/routes/route_name.dart';
import 'package:whatsapp_app/utils/extension/custom_theme_extension.dart';
import 'package:whatsapp_app/widgets/text_widget.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  void navigateToLoginPage(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      RoutesName.login,
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 10,
                ),
                child: Image.asset(
                  'assets/images/circle.png',
                  color: context.theme.circleImageColor,
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: Column(
              children: [
                TextWidget(
                  text: lang.welcomeToWhatsApp,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 20,
                  ),
                  child: Builder(
                    builder: (context) {
                      final lang = AppLocalizations.of(context)!;

                      return RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: TextStyle(
                            color: context.theme.greyColor,
                            height: 1.5,
                          ),
                          children: [
                            TextSpan(
                              text: "${lang.readOur} ",
                            ),
                            TextSpan(
                              text: "${lang.privacyPolicy} ",
                              style: TextStyle(
                                color: context.theme.blueColor,
                              ),
                            ),
                            TextSpan(
                              text: "${lang.tapAgreeContinue} ",
                            ),
                            TextSpan(
                              text: lang.termsOfServices,
                              style: TextStyle(
                                color: context.theme.blueColor,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                CustomElevatedButton(
                  onPressed: () => navigateToLoginPage(context),
                  text: lang.agreeAndContinue,
                ),

                const SizedBox(height: 50),

                const LanguageButton(),
              ],
            ),
          )
        ],
      ),
    );
  }
}