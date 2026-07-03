import 'package:equatable/equatable.dart';

abstract class CategoryEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchCategories extends CategoryEvent {}
class AddCategory extends CategoryEvent {
  final String name;
  final String description;
  AddCategory(this.name, this.description);
  @override
  List<Object> get props => [name, description];
}
class DeleteCategory extends CategoryEvent {
  final int id;
  DeleteCategory(this.id);
  @override
  List<Object> get props => [id];
}