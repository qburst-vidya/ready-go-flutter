import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ready_go/models/category_list.dart';
import 'package:ready_go/models/checklist_items.dart';
import 'package:ready_go/models/create_category.dart';
import 'package:ready_go/models/create_checklist_items.dart';
import 'package:ready_go/utils/api_client.dart';

class ApiService {
  final Dio _dio;
  final String baseUrl = "http://0.0.0.0:8080";
  ApiService(Ref ref) : _dio = ApiClient.createDio(ref, "http://0.0.0.0:8080");

  Future<List<Category>> getCategories() async {
    try {
      final response = await _dio.get('/checklist-category');

      return (response.data['data']['category'] as List)
          .map((json) => Category.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch category: $e');
    }
  }

  //Add new category
  Future<Category> addCategory(CreateCategory body) async {
    try {
      final response = await _dio.post(
        '/checklist-category',
        data: body.toJson(),
      );
      final data = response.data['data'] as Map<String, dynamic>;
      return Category.fromJson(data);
    } catch (e) {
      throw Exception('Failed to fetch category: $e');
    }
  }

  //Delete selected category
  Future<Map<String, dynamic>> deleteCategory(Map<String, dynamic> body) async {
    try {
      final response = await _dio.delete('/checklist-category', data: body);
      return response.data;
    } catch (e) {
      throw Exception('Failed to delete the category: $e');
    }
  }

  //get checklist category list
  Future<List<ChecklistItems>> fatchChecklistCategories() async {
    try {
      final response = await _dio.get('/checklist-items');

      return (response.data['data']['category'] as List)
          .map((json) => ChecklistItems.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch category: $e');
    }
  }

  //get category items for category
  Future<List<ChecklistItems>> getCategorieItems(int categoryId) async {
    try {
      final response = await _dio.get(
        '/checklist-items',
        queryParameters: {'categoryId': categoryId},
      );
      return (response.data['data']['category'] as List)
          .map((json) => ChecklistItems.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch category: $e');
    }
  }

  //Add new checklist item
  Future<ChecklistItems> addCheckListItem(CreateChecklistItems body) async {
    try {
      final response = await _dio.post('/checklist-items', data: body.toJson());
      final data = response.data['data'] as Map<String, dynamic>;
      return ChecklistItems.fromJson(data);
    } catch (e) {
      throw Exception('Failed to fetch category: $e');
    }
  }

  //delete checklist item
  Future<Map<String, dynamic>> deleteCheckListItem(
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await _dio.delete('/checklist-items', data: body);
      final data = response.data as Map<String, dynamic>;
      return data;
    } catch (e) {
      throw Exception('Failed to fetch category: $e');
    }
  }
}
