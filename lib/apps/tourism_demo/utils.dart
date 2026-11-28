import 'package:material_ui/material_ui.dart';

Matrix4 _pmat(num pv) {
  return Matrix4(
    1.0,
    0.0,
    0.0,
    0.0, //
    0.0,
    1.0,
    0.0,
    0.0, //
    0.0,
    0.0,
    1.0,
    pv * 0.001, //
    0.0,
    0.0,
    0.0,
    1.0,
  );
}

Matrix4 perspective = _pmat(1.0);
