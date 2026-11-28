import 'package:material_ui/material_ui.dart';

import '../user.dart';
import 'dart:io';

class UserImage extends StatelessWidget
{
  @override
  Widget build(BuildContext context)
  {
    return User.userImagePath != null
    ? Container
    (
      decoration: BoxDecoration(image: DecorationImage(image: FileImage(File(User.userImagePath!)), fit: BoxFit.cover, alignment: Alignment.center))
    ) : Container(decoration: BoxDecoration(image: DecorationImage(image: AssetImage('res/user.png'), fit: BoxFit.cover, alignment: Alignment.center)));
  }
}