import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/presentation/pages/web/widgets/left_side_widget.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/presentation/pages/web/widgets/right_side_widget.dart';
import 'package:responsive_builder/responsive_builder.dart';

class WebPage extends StatelessWidget {
  final SizingInformation sizingInformation;

  const WebPage({
    super.key,
    required this.sizingInformation,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Row(
          children: [
            LeftSideWidget(sizingInformation: sizingInformation,),
            Expanded(child: RightSideWidget(
              sizingInformation: sizingInformation,
            )),
          ],
        ),
      ),
    );
  }
}
