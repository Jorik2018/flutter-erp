import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/openflutterecommerce/config/theme.dart';
import 'package:flutter_erp/apps/openflutterecommerce/data/model/sort_rules.dart';

import '../widgets.dart';

class OpenFlutterSortBy extends StatelessWidget {
  final Function(SortRules) onSelect;
  final SortRules? currentSortBy;

  const OpenFlutterSortBy({
    Key? key,
    required this.onSelect,
    this.currentSortBy,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var _theme = Theme.of(context);
    var fullWidth = MediaQuery.of(context).size.width;
    return OpenFlutterBottomPopup(
      title: 'Sort By',
      child: Container(
        padding: EdgeInsets.only(top: AppSizes.sidePadding),
        child: Column(children: buildSortBy(fullWidth, _theme)),
      ),
    );
  }

  List<Widget> buildSortBy(double width, ThemeData _theme) {
    return SortRules.options
        .map(
          (rule) => OpenFlutterClickableLine(
            height: 58,
            width: width,
            title: rule.getSortTitle(),
            sortRules: rule,
            backgroundColor: rule == currentSortBy
                ? _theme.highlightColor
                : null,
            textColor: rule == currentSortBy ? AppColors.white : null,
            onTap: ((rule) => {onSelect(rule)}),
          ),
        )
        .toList(growable: false);
  }
}
