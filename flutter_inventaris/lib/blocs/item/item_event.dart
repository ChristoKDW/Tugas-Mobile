import 'package:equatable/equatable.dart';

abstract class ItemEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchItems extends ItemEvent {}
class AddItem extends ItemEvent {
  final int categoryId;
  final String name;
  final int quantity;
  final double price;
  AddItem(this.categoryId, this.name, this.quantity, this.price);
  @override
  List<Object> get props => [categoryId, name, quantity, price];
}
class DeleteItem extends ItemEvent {
  final int id;
  DeleteItem(this.id);
  @override
  List<Object> get props => [id];
}