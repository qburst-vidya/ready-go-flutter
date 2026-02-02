import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ready_go/models/category_list.dart';
import 'package:ready_go/models/create_category.dart';
import 'package:ready_go/repositories/category_repository.dart';


class CategoryListNotifierViewModel extends StateNotifier<AsyncValue<List<Category>>> {
  final CategoryRepository _repository;

  CategoryListNotifierViewModel(this._repository) : super(const AsyncValue.loading()) {
    getCategories();
  } 

  //get categories
  Future<void> getCategories() async {
    try {
      final categories = await _repository.getCategory();
      state = AsyncValue.data(categories);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  //Add category
  Future<void> addCategory(CreateCategory category) async {
    try {
      final currentCategory = state.value ?? [];
      var newCategory = await _repository.addCategory(category);
      state = AsyncValue.data([...currentCategory, newCategory]);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  //delete category
  Future<void> deleteCategory(Map<String, dynamic> body) async {
    try {
      var result = await _repository.deleteCategory(body);
      if(result['status_code'] == 200) {
        getCategories();
      }
      
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

class CategoryModel {
  final List<Category> categoryList;
  final bool isLoading;
  final Object? error;

  CategoryModel({
    required this.categoryList,
    required this.isLoading,
    required this.error,
  });
}
