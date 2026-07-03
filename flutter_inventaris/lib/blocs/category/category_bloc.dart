import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import '../../models/category.dart';
import 'category_event.dart';
import 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final ApiService apiService;

  CategoryBloc(this.apiService) : super(CategoryInitial()) {
    on<FetchCategories>((event, emit) async {
      emit(CategoryLoading());
      try {
        final List<dynamic> data = await apiService.get('/categories');
        final categories = data.map((e) => Category.fromJson(e)).toList();
        emit(CategoryLoaded(categories));
      } catch (e) {
        emit(CategoryError(e.toString()));
      }
    });

    on<AddCategory>((event, emit) async {
      try {
        await apiService.post('/categories', {'name': event.name, 'description': event.description});
        add(FetchCategories());
      } catch (e) {
        emit(CategoryError(e.toString()));
      }
    });

    on<DeleteCategory>((event, emit) async {
      try {
        await apiService.delete('/categories/${event.id}');
        add(FetchCategories());
      } catch (e) {
        emit(CategoryError(e.toString()));
      }
    });
  }
}