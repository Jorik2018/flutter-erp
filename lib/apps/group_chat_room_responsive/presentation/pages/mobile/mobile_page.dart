import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/presentation/pages/mobile/widget/body_widget.dart';
import 'package:responsive_builder/responsive_builder.dart';

class MobilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context,sizingInformation){
        return Scaffold(
          body: Container(
            child: BodyWidgetMobile(sizingInformation: sizingInformation,),
          ),
        );
      },
    );
  }
}
