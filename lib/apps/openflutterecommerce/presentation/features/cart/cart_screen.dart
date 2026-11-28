import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_erp/apps/openflutterecommerce/presentation/features/cart/views/cart_view.dart';
import 'package:flutter_erp/apps/openflutterecommerce/presentation/features/wrapper.dart';
import 'package:flutter_erp/apps/openflutterecommerce/presentation/widgets/widgets.dart';

import 'cart.dart';

class CartScreen extends StatefulWidget {
  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: OpenFlutterScaffold(
        body: BlocProvider<CartBloc>(
          create: (context) {
            return CartBloc()..add(CartLoadedEvent());
          },
          child: CartWrapper(),
        ),
        bottomMenuIndex: 2,
      ),
    );
  }
}

class CartWrapper extends StatefulWidget {
  @override
  _CartWrapperState createState() => _CartWrapperState();
}

class _CartWrapperState extends OpenFlutterWrapperState<CartWrapper> {
  //State createState() => OpenFlutterWrapperState();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (BuildContext context, CartState state) {
        return getPageView(<Widget>[CartView(changeView: changePage)]);
      },
    );
  }
}
