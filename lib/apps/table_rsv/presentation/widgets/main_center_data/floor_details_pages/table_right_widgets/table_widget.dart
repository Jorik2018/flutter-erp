import 'package:material_ui/material_ui.dart';

class TableWidget extends StatelessWidget {
  final double? left;
  final double? top;
  final double? height;
  final double? fontSize;
  final String tableImage;
  final String title;
  final Color? color;
  final VoidCallback tableClickListener;

  const TableWidget({
    super.key,
    this.top,
    this.left,
    this.color,
    this.height,
    this.fontSize,
    required this.tableClickListener,
    required this.tableImage,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: tableClickListener,
      child: SizedBox(
        height: height ?? 40,
        child: Stack(
          children: [
            Image.asset(
              tableImage,
              height: height ?? 40,
              fit: BoxFit.fill,
              color: color,
            ),
            Positioned(
              top: top ?? 6,
              left: left ?? 5,
              child: Text(
                title,
                style: TextStyle(
                  fontSize: fontSize ?? 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
