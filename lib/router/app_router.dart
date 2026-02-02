import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ready_go/models/category_list.dart';
import 'package:ready_go/features/category_detail/view/category_detail_view.dart';
import 'package:ready_go/views/category_list_view.dart';

class AppRoutePath {
  AppRoutePath._(); // prevents creating an instance of AppRoutePath
  static const String home = 'category';
  static const String categoryDetail = 'category_detail';
}

class AppRouter {
  AppRouter._(); // prevents creating an instance of AppRouter

  static const String _home = '/';
  static const String _categoryDetail = '/category_detail';

  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();

  static GoRouter router(WidgetRef ref) {
    return GoRouter(
      initialLocation: _home,
      debugLogDiagnostics: true,
      navigatorKey: rootNavigatorKey,
      errorBuilder:
          (context, state) =>
              Scaffold(body: Center(child: Text('Error: ${state.error}'))),
      redirect: (context, state) {
        // Add your authentication logic here if needed
        return null;
      },
      routes: [
        GoRoute(
          name: AppRoutePath.home,
          path: _home,
          builder:
              (context, state) => Scaffold(
                appBar: AppBar(
                  title: const Text('Category List'),
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                body: CategoryListView(),
              ),
        ),
        GoRoute(
          name: AppRoutePath.categoryDetail,
          path: _categoryDetail,
          builder: (context, state) {
            Category category;
            if (state.extra is Map<String, dynamic>) {
              category = Category.fromJson(state.extra as Map<String, dynamic>);
            } else {
              category = state.extra as Category;
            }

            return CategoryDetailView(category: category);
          },
        ),
      ],
    );
  }
}
