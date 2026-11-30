import 'package:flutter_erp/apps/covid/data.dart';
import 'package:flutter_erp/apps/covid/widgets/drop-down.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCountry = 'USA';

  void setSelectedCountry(String? country) {
    setState(() {
      selectedCountry = country ?? 'USA';
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: [
          _buildHeader(screenHeight)
        ],
      ),
    );
  }
  
  SliverToBoxAdapter _buildHeader(double screenHeight) {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:  [
                const Text(
                  'COVID-19'
                ),
                CDropDown(
                    countries: const ['CN', 'FR', 'IN', 'IT', 'UK', 'USA'],
                    country: selectedCountry,
                    onChanged: setSelectedCountry
                )
              ],
            ),
            SizedBox(height: screenHeight * 0.03,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Are you feeling sick?'
                ),
                SizedBox(height: screenHeight * 0.01,),
                const Text(
                  'If you feel sick with any COVID-19 symptoms, please call or text us immediately for help'
                ),
                SizedBox(
                  height: screenHeight * 0.03,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 20
                        ),
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)
                        )
                      ),
                      icon: Icon(Icons.phone, color: Colors.white,),
                      onPressed: () {},
                      label: Text('Call Now'),
                    ),
                    TextButton.icon(
                      style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 20
                          ),
                          textStyle: TextStyle(
                            color: Colors.white,
                          ),
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)
                          )
                      ),
                      icon: Icon(Icons.sms, color: Colors.white,),
                      onPressed: () {},
                      label: Text('Send SMS'),
                    )
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }

}
