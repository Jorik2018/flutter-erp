import 'package:material_ui/material_ui.dart';

class DividerHorWidget extends StatelessWidget {
  final double? thickness;
  const DividerHorWidget({Key? key,this.thickness}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: thickness==null?2.5:thickness,
    );
  }
}
