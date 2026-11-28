import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';

AppState state(BuildContext context) => Provider.of<AppState>(context);
