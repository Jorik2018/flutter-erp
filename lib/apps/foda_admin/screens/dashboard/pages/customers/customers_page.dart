import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/foda_admin/components/app_scaffold.dart';

class CustomersPage extends StatelessWidget {
  const CustomersPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appbar: AppBar(title: const Text("Customers")),
      body: Container(),
    );
  }
}
