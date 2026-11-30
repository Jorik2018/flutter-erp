import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/presentation/pages/mobile/welcome_page_mobile.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/presentation/pages/tablet/welcome_page_tablet.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/presentation/pages/web/welcome_page_web.dart';
import 'package:responsive_builder/responsive_builder.dart';

class WelcomeScreen extends StatelessWidget {
  final String uid;

  const WelcomeScreen({super.key, required this.uid});
  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context,sizingInformation){
        if (sizingInformation.isDesktop){
          return WelcomePageWeb(uid: uid,);
        }
        if (sizingInformation.isTablet){
          return WelcomePageTablet(uid: uid,);
        }
        return WelcomePageMobile(uid: uid,);
      },
    );
  }
}
