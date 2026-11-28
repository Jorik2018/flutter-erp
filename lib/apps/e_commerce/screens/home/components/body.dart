import 'package:flutter_erp/apps/e_commerce/constants.dart';
import 'package:flutter_erp/apps/e_commerce/models/product.dart';
import 'package:flutter_erp/apps/e_commerce/screens/details/details.dart';
import 'categories.dart';
import 'item-card.dart';
import 'package:material_ui/material_ui.dart';

class Body extends StatelessWidget {
  const Body({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Padding(
          padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding, vertical: kDefaultPadding),
          child: Text(
            'Women',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        Categories(),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
            child: GridView.builder(
              itemCount: Product.products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 5,
                crossAxisSpacing: 5,
                childAspectRatio: 0.75
              ),
              itemBuilder: (context, index) => ItemCard(
                  product: Product.products[index],
                  press: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => DetailsScreen(product: Product.products[index]))
                    );
                  }
              ),
            ),
          ),
        ),
        SizedBox(height: 10,)
      ],
    );
  }
}
