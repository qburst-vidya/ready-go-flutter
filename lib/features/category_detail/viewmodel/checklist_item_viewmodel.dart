import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ready_go/models/checklist_items.dart';
import 'package:ready_go/models/create_checklist_items.dart';
import 'package:ready_go/repositories/category_repository.dart';

class ChecklistItemsNotifierViewModel
    extends StateNotifier<AsyncValue<List<ChecklistItems>>> {
  ChecklistItemsNotifierViewModel(this.repo, {required this.categoryId})
    : super(const AsyncValue.loading()) {
    loadChecklistItems(categoryId); //auto-load with ID
  }

  final CategoryRepository repo;
  final int categoryId;

  Future<void> loadChecklistItems(int categoryId) async {
    try {
      final data = await repo.getCategoryItems(categoryId);
      state = AsyncValue.data(data);
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }

  //add new item
  Future<void> addNewChecklistItem(CreateChecklistItems item) async {
    try {
      final currentItemLists = state.value ?? [];
      final result = await repo.addCategoryItem(item);
      state = AsyncValue.data([...currentItemLists, result]);
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }

  //delete selected checklist item
  Future<void> deleteChecklistItem(int itemId) async {
    var body = {"id": itemId};
    var result = await repo.deleteChecklistItem(body);
    if (result["status_code"] == 200) {
      state = state.whenData(
        (checklistItem) =>
            checklistItem.where((item) => item.id != itemId).toList(),
      );
    }
  }

  void toggle(int index) {
    state = state.whenData((items) {
      return [
        for (int i = 0; i < items.length; i++)
          if (i == index)
            items[i].copyWith(
              selected:
                  items[i].selected != null ? !(items[i].selected)! : true,
            )
          else
            items[i],
      ];
    });
  }
}
