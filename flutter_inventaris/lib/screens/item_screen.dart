import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/item/item_bloc.dart';
import '../blocs/item/item_event.dart';
import '../blocs/item/item_state.dart';

class ItemScreen extends StatelessWidget {
  final _categoryIdController = TextEditingController();
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();
  final _priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Barang')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('Tambah Barang'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(controller: _categoryIdController, decoration: InputDecoration(labelText: 'Category ID'), keyboardType: TextInputType.number),
                    TextField(controller: _nameController, decoration: InputDecoration(labelText: 'Nama')),
                    TextField(controller: _quantityController, decoration: InputDecoration(labelText: 'Jumlah'), keyboardType: TextInputType.number),
                    TextField(controller: _priceController, decoration: InputDecoration(labelText: 'Harga'), keyboardType: TextInputType.number),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    final categoryId = int.tryParse(_categoryIdController.text) ?? 0;
                    final quantity = int.tryParse(_quantityController.text) ?? 0;
                    final price = double.tryParse(_priceController.text) ?? 0.0;
                    
                    if (categoryId == 0 || quantity == 0 || price == 0) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Pastikan Category ID, Jumlah, dan Harga berisi angka valid')));
                      return;
                    }

                    context.read<ItemBloc>().add(AddItem(
                      categoryId,
                      _nameController.text,
                      quantity,
                      price
                    ));
                    Navigator.pop(context);
                  },
                  child: Text('Simpan'),
                )
              ],
            ),
          );
        },
        child: Icon(Icons.add),
      ),
      body: BlocBuilder<ItemBloc, ItemState>(
        builder: (context, state) {
          if (state is ItemLoading) return Center(child: CircularProgressIndicator());
          if (state is ItemError) return Center(child: Text(state.message));
          if (state is ItemLoaded) {
            return ListView.builder(
              itemCount: state.items.length,
              itemBuilder: (context, index) {
                final item = state.items[index];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text('Qty: ${item.quantity} - Rp ${item.price} (Cat: ${item.category?.name})'),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      context.read<ItemBloc>().add(DeleteItem(item.id));
                    },
                  ),
                );
              },
            );
          }
          return Center(child: Text('Tidak ada data'));
        },
      ),
    );
  }
}