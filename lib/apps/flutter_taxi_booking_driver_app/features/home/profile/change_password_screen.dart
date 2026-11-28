import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/flutter_taxi_booking_driver_app/common/my_colors.dart';
import 'package:flutter_erp/apps/flutter_taxi_booking_driver_app/widgets/flat_button_widget.dart';
import 'package:flutter_erp/apps/flutter_taxi_booking_driver_app/widgets/password_textfield.dart';
import 'package:flutter_erp/apps/flutter_taxi_booking_driver_app/widgets/viit_appbar.dart';

class ChangePasswordScreen extends StatelessWidget {
  static const String routeName = "changepassword";

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Scaffold(
          appBar: ViitAppBar(
            onLeadingPressed: () {
              Navigator.of(context).pop();
            },
            leadingWidget: ViitAppBarIconWidget(
              viitAppBarIconType: ViitAppBarIconTypes.BACK,
            ),
            titleWidget: ViitTitleWidget("Change Password"),
          ),
          body: Padding(
            padding: const EdgeInsets.all(21.0),
            child: Column(
              children: <Widget>[
                PasswordFormField(hintText: "Enter Old Password"),
                PasswordFormField(hintText: "Enter Password"),
                PasswordFormField(hintText: "Enter Confirm Password"),
                TextButtonWidget(
                  btnTxt: "Submit",
                  btnColor: kAccentColor,
                  btnOnTap: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
