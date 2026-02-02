import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ready_go/category_providers.dart';
import 'package:ready_go/models/category_list.dart';
import 'package:ready_go/models/create_checklist_items.dart';
import 'package:ready_go/features/category_detail/widgets/checklist_checkbox.dart';

final checkListTextProvider = StateProvider<String>((ref) => '');

class CategoryDetailView extends ConsumerWidget {
  const CategoryDetailView({super.key, required this.category});

  final Category category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Card(
                elevation: 8,
                margin: EdgeInsets.all(20),
                child: ChecklistCheckboxGroup(categoryId: category.id),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => showAddItemDialog(context, ref),
      ),
    );
  }

  // addNewCategoryItem(WidgetRef ref) {
  //   var name = ref.read(checkListTextProvider);
  //   final checklistItem = CreateChecklistItems(
  //     name: name,
  //     categoryId: category.id,
  //   );
  //   final repository = ref.watch(categoryRepositoryProvider);
  //   repository.addCategoryItem(checklistItem);
  // }

  void showAddItemDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Enter Checklist item'),
          content: Column(
            children: [
              TextField(
                onChanged:
                    (value) =>
                        ref.read(checkListTextProvider.notifier).state = value,
                decoration: const InputDecoration(labelText: 'Name'),
                autofocus: true,
              ),
              const SizedBox(height: 12),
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
                addNewCheckListItem(ref);
                context.pop();
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  addNewCheckListItem(WidgetRef ref) {
    CreateChecklistItems newItem = CreateChecklistItems(
      name: ref.read(checkListTextProvider),
      categoryId: category.id,
    );
    ref
        .read(checklistItemProvider(category.id).notifier)
        .addNewChecklistItem(newItem);
  }
}
