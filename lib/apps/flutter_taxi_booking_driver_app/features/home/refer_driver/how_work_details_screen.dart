import 'package:flutter/cupertino.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/flutter_taxi_booking_driver_app/common/my_colors.dart';
import 'package:flutter_erp/apps/flutter_taxi_booking_driver_app/widgets/viit_appbar.dart';

class HowWorkDetailsScreen extends StatelessWidget {
  static const String routeName = "freerideshowworksdetails";

  @override
  Widget build(BuildContext context) {
    return HowWorkDetails();
  }
}

class HowWorkDetails extends StatefulWidget {
  @override
  _FreeRidesHowWorkDetailsState createState() =>
      _FreeRidesHowWorkDetailsState();
}

class _FreeRidesHowWorkDetailsState extends State<HowWorkDetails> {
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
            titleWidget: ViitTitleWidget("Refer a Driver"),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                children: <Widget>[
                  Text(
                    "How Invites Work",
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontSize: 20,
                      color: kLoginBlack,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Every time a Vitt rider signs up with your invite code, they get  a free ride (amount varies by location).\n\nTheir free ride automatically applies to their  first ride. \n\nDiscounts apply automatically in your country and expire 60 days from their issue date.",
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: kTextLoginfaceid,
                      fontSize: 14,
                      letterSpacing: 1.3,
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
