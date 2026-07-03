import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/category/category_bloc.dart';
import '../blocs/category/category_event.dart';
import '../blocs/category/category_state.dart';

class CategoryScreen extends StatelessWidget {
  final _nameController = TextEditingController();
  final _descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kategori')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('Tambah Kategori'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: _nameController, decoration: InputDecoration(labelText: 'Nama')),
                  TextField(controller: _descController, decoration: InputDecoration(labelText: 'Deskripsi')),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    context.read<CategoryBloc>().add(AddCategory(_nameController.text, _descController.text));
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
      body: BlocBuilder<CategoryBloc, CategoryState>(
        builder: (context, state) {
          if (state is CategoryLoading) return Center(child: CircularProgressIndicator());
          if (state is CategoryError) return Center(child: Text(state.message));
          if (state is CategoryLoaded) {
            return ListView.builder(
              itemCount: state.categories.length,
              itemBuilder: (context, index) {
                final cat = state.categories[index];
                return ListTile(
                  title: Text(cat.name),
                  subtitle: Text(cat.description ?? ''),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      context.read<CategoryBloc>().add(DeleteCategory(cat.id));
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