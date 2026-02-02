import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ready_go/category_providers.dart';
import 'package:ready_go/models/create_category.dart';
import 'package:ready_go/router/app_router.dart';
import 'package:ready_go/viewmodels/category_viewmodel.dart';
import 'package:ready_go/views/test_widgets.dart';

// Providers for text values (no controllers needed)
final text1Provider = StateProvider<String>((_) => '');
final text2Provider = StateProvider<String>((_) => '');

class CategoryListView extends ConsumerWidget {
  const CategoryListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(categoryViewModelProvider);
    if (viewModel.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (viewModel.error != null) {
      return Center(child: Text('Error: ${viewModel.error}'));
    }
    return Scaffold(
      appBar: AppBar(
        title: Text("Checklist Category"),
        actions: [
          IconButton(
            onPressed: () => showAddDialog(context, ref),
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: viewModel.categoryList.length,
        itemBuilder: (context, index) {
          var category = viewModel.categoryList[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(category.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Description: ${category.description}'),
                  Text('Last Updated: ${category.lastUsedAt}'),
                ],
              ),
              trailing: IconButton(
                //onPressed: () => deleteCategory(ref, category.id),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => ColorTweenExample(),
                    ),
                  );
                },
                icon: Icon(Icons.delete),
              ),
              onTap: () {
                context.pushNamed(AppRoutePath.categoryDetail, extra: category);
              },
            ),
          );
        },
      ),
    );
  }

  void showAddDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Enter details'),
          content: Column(
            children: [
              TextField(
                onChanged:
                    (value) => ref.read(text1Provider.notifier).state = value,
                decoration: const InputDecoration(labelText: 'Name'),
                autofocus: true,
              ),
              const SizedBox(height: 12),
              TextField(
                onChanged:
                    (value) => ref.read(text2Provider.notifier).state = value,

                decoration: const InputDecoration(
                  labelText: 'Enter description',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                context.pop();
              },
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                addNewCategory(ref);
                context.pop();
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  //Create a new category
  addNewCategory(WidgetRef ref) {
    var name = ref.read(text1Provider);
    var desc = ref.read(text2Provider);
    var lastDate = DateTime.now();
    final category = CreateCategory(
      name: name,
      description: desc,
      lastUsedAt: lastDate,
    );
    ref.read(categoryListProvider.notifier).addCategory(category);
  }

  //delete category
  deleteCategory(WidgetRef ref, int id) {
    var body = {"id": id};
    ref.read(categoryListProvider.notifier).deleteCategory(body);
  }
}
