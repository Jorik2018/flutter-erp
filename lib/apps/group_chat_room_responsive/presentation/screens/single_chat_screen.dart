import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/presentation/pages/mobile/single_chat_page_mobile.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/presentation/pages/tablet/single_chat_page_tablet.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/presentation/pages/web/single_chat_page_web.dart';
import 'package:responsive_builder/responsive_builder.dart';

class SingleChatScreen extends StatelessWidget {
  final String username;
  final String uid;

  const SingleChatScreen({
    super.key,
    required this.username,
    required this.uid,
  });
  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        if (sizingInformation.isDesktop) {
          return SingleChatPageWeb(uid: uid, userName: username);
        }
        if (sizingInformation.isTablet) {
          return SingleChatPageTablet(uid: uid, userName: username);
        }
        return SingleChatPageMobile(userName: username, uid: uid);
      },
    );
  }
}
