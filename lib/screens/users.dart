import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app_varios/features/items/data_provider.dart';

class Users extends ConsumerWidget {
  const Users({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemAsync = ref.watch(fetchItemsProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Usuarios')),
      body: itemAsync.when(
        data: (list_user) => ListView.builder(
          itemCount: list_user.length,
          itemBuilder: (context, index) {
            final users = list_user[index];
            return ListTile(
              // Si es una variable simple o un mapa, se usa ${} para evitar errores
              title: Text('email: ${users['email']}'),
              subtitle: Text('nombre: ${users['username']}'),
            );
          },
        ),
        error: (err, stack) =>
            Center(child: Text('Error al cargar un usuario')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
