import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/auth/auth_bloc.dart';
import '../blocs/auth/auth_event.dart';
import 'category_screen.dart';
import 'item_screen.dart';
import '../blocs/category/category_bloc.dart';
import '../blocs/category/category_event.dart';
import '../blocs/item/item_bloc.dart';
import '../blocs/item/item_event.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard Inventaris'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              context.read<AuthBloc>().add(LogoutRequested());
              Navigator.pushReplacementNamed(context, '/login');
            },
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                context.read<CategoryBloc>().add(FetchCategories());
                Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryScreen()));
              },
              child: Text('Kelola Kategori'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.read<ItemBloc>().add(FetchItems());
                Navigator.push(context, MaterialPageRoute(builder: (_) => ItemScreen()));
              },
              child: Text('Kelola Barang'),
            ),
          ],
        ),
      ),
    );
  }
}