import 'package:flutter_erp/apps/covidelivery/pages/home/home_page.dart';
import 'package:flutter_erp/apps/covidelivery/pages/home/widgets/bottom_nav_bar.dart';
import 'package:flutter_erp/apps/covidelivery/pages/map/map_page.dart';
import 'package:flutter_erp/apps/covidelivery/states/navigation_state.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CovidDeliveryHome extends StatelessWidget {
  CovidDeliveryHome({super.key});

  final List<Widget> pages = [
    HomePage(),
    MapPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => NavigationState(context),
      child: Scaffold(
        body: Consumer<NavigationState>(
          builder: (context, state, _) => Column(
            children: [
              Expanded(child: pages[state.tab!]),
              BottomNavBar(),
            ],
          ),
        ),
      ),
    );
  }
}
