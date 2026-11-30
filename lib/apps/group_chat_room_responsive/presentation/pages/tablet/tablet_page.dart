import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/presentation/pages/tablet/widgets/left_side_widget.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/presentation/pages/tablet/widgets/right_side_widget.dart';
import 'package:responsive_builder/responsive_builder.dart';

class TabletPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context,sizingInformation){
        return Scaffold(
          body: Row(
            children: [
              LeftSideWidget(sizingInformation: sizingInformation,),
              Expanded(child: RightSideWidget(
                sizingInformation: sizingInformation,
              )),
            ],
          ),
        );
      },
    );
  }
}
