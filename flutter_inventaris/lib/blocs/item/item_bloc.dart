import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import '../../models/item.dart';
import 'item_event.dart';
import 'item_state.dart';

class ItemBloc extends Bloc<ItemEvent, ItemState> {
  final ApiService apiService;

  ItemBloc(this.apiService) : super(ItemInitial()) {
    on<FetchItems>((event, emit) async {
      emit(ItemLoading());
      try {
        final List<dynamic> data = await apiService.get('/items');
        final items = data.map((e) => Item.fromJson(e)).toList();
        emit(ItemLoaded(items));
      } catch (e) {
        emit(ItemError(e.toString()));
      }
    });

    on<AddItem>((event, emit) async {
      try {
        await apiService.post('/items', {
          'category_id': event.categoryId,
          'name': event.name,
          'quantity': event.quantity,
          'price': event.price
        });
        add(FetchItems());
      } catch (e) {
        emit(ItemError(e.toString()));
      }
    });

    on<DeleteItem>((event, emit) async {
      try {
        await apiService.delete('/items/${event.id}');
        add(FetchItems());
      } catch (e) {
        emit(ItemError(e.toString()));
      }
    });
  }
}