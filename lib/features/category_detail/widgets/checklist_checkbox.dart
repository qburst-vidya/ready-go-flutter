import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ready_go/category_providers.dart';

class ChecklistCheckboxGroup extends ConsumerWidget {
  const ChecklistCheckboxGroup({super.key, required this.categoryId});

  final int categoryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final checklistAsync = ref.watch(checklistItemProvider(categoryId));
    final notifier = ref.read(checklistItemProvider(categoryId).notifier);

    return checklistAsync.when(
      data:
          (checklistItems) => ListView.builder(
            itemCount: checklistItems.length,
            itemBuilder: (context, index) {
              final checklistItem = checklistItems[index];
              return Row(
                children: [
                  Expanded(
                    child: CheckboxListTile(
                      value: checklistItem.selected ?? false,
                      title: Text(checklistItem.name),
                      onChanged: (_) => notifier.toggle(index),
                    ),
                  ),
                  IconButton(onPressed: () {
                    notifier.deleteChecklistItem(checklistItem.id);
                  }, icon: Icon(Icons.delete)),

                  SizedBox(width: 16),
                ],
              );
            },
          ),
      error: (e, _) => Center(child: Text('Error: $e')),
      loading: () => const Center(child: CircularProgressIndicator()),
    );
  }
}
