// Home Screen Bloc Events
// Author: openflutterproject@gmail.com
// Date: 2020-02-06

import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/openflutterecommerce/data/model/product.dart';

@immutable
abstract class HomeEvent extends Equatable {
  @override
  List<Object> get props => [];
}

@immutable
class HomeLoadEvent extends HomeEvent {
  @override
  String toString() => 'Home is Loaded';
}

class HomeAddToFavoriteEvent extends HomeEvent {
  final bool isFavorite;
  final Product product;

  HomeAddToFavoriteEvent({required this.isFavorite, required this.product});

  @override
  List<Object> get props => [isFavorite, product];
}
