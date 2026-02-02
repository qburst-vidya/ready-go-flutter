import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ready_go/features/category_detail/viewmodel/checklist_item_viewmodel.dart';
import 'package:ready_go/models/category_list.dart';
import 'package:ready_go/models/checklist_items.dart';
import 'package:ready_go/repositories/category_repository.dart';
import 'package:ready_go/services/api_service.dart';
import 'package:ready_go/viewmodels/category_viewmodel.dart';




//Provider for API service

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService(ref);
});

// Provider for category repository
final categoryRepositoryProvider = Provider((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return CategoryRepository(apiService);
});

//Viewmodel for Category list
final categoryListProvider =
    StateNotifierProvider<CategoryListNotifierViewModel, AsyncValue<List<Category>>>((
      ref,
    ) {
      final repository = ref.watch(categoryRepositoryProvider);
      return CategoryListNotifierViewModel(repository);
    });

// provider for categoryModel
final categoryViewModelProvider = Provider((ref) {
  final categoryListAsync = ref.watch(categoryListProvider);
  return CategoryModel(
    categoryList: categoryListAsync.when(
      data: (categories) => categories,
      error: (error, stack) => [],
      loading: () => [],
    ),
    isLoading: categoryListAsync.isLoading,
    error: categoryListAsync.error,
  );
});

//Provider for checklistitem viewmodel
final checklistItemProvider = StateNotifierProvider.family<
  ChecklistItemsNotifierViewModel,
  AsyncValue<List<ChecklistItems>>,
  int
>((ref, categoryId) {
  final repo = ref.watch(categoryRepositoryProvider);
  return ChecklistItemsNotifierViewModel(repo, categoryId: categoryId);
});