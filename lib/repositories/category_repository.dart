

import 'package:ready_go/models/category_list.dart';
import 'package:ready_go/models/checklist_items.dart';
import 'package:ready_go/models/create_category.dart';
import 'package:ready_go/models/create_checklist_items.dart';
import 'package:ready_go/services/api_service.dart';

abstract class ICategoryRepository {

  //get category
  Future<List<Category>> getCategory();

  //Add new category
  Future addCategory(CreateCategory body);

  //delete a category
  Future<Map<String,dynamic>> deleteCategory(Map<String,dynamic> body);

    //get categoryitem for category
  Future<List<ChecklistItems>> getCategoryItems(int categoryId);

  //Add new category item
  Future addCategoryItem(CreateChecklistItems body);

  //delete a category
  Future<Map<String,dynamic>> deleteChecklistItem(Map<String,dynamic> body);

}

class CategoryRepository implements ICategoryRepository{
  final ApiService _apiService;

  CategoryRepository(this._apiService);

  @override
  Future<List<Category>> getCategory() {
   return _apiService.getCategories();
  }

    @override
  Future<Category> addCategory(CreateCategory body) {
   return _apiService.addCategory(body);
  }
  
  //delete category
  @override
  Future<Map<String,dynamic>> deleteCategory(Map<String,dynamic> body) {
    return _apiService.deleteCategory(body);
  }
  
  
  @override
  Future<List<ChecklistItems>> getCategoryItems(int categoryId) {
   return _apiService.getCategorieItems(categoryId);
  }
  
  //create new category item
  @override
  Future<ChecklistItems> addCategoryItem(CreateChecklistItems body) {
    return _apiService.addCheckListItem(body);
  }

    //create new category item
  @override
  Future<Map<String,dynamic>> deleteChecklistItem(Map<String,dynamic> body) {
    return _apiService.deleteCheckListItem(body);
  }



  
}