import 'components/body.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';

import '../../constants.dart';

class ECommerceScreen extends StatefulWidget {
  const ECommerceScreen({Key? key}) : super(key: key);

  @override
  State<ECommerceScreen> createState() => _ECommerceScreenState();
}

class _ECommerceScreenState extends State<ECommerceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Body(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset(
            'icons/back.svg',
            color: kTextColor,
          ),
          onPressed: () {},
        ),
        actions: <Widget> [
          IconButton(
            icon: SvgPicture.asset(
              'icons/search.svg',
              color: kTextColor,
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: SvgPicture.asset(
              'icons/cart.svg',
              color: kTextColor,
            ),
            onPressed: () {},
          ),
          const SizedBox(
            width: kDefaultPadding / 2,
          )
        ],
      )
    );
  }
}
