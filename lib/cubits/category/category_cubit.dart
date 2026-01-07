import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/category_service.dart';
import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final CategoryService _categoryService = CategoryService();

  CategoryCubit() : super(CategoryInitial());

  /// Load all categories (flat list and tree)
  Future<void> loadCategories() async {
    emit(CategoryLoading());
    try {
      final categoriesResult = await Future.wait([
        _categoryService.getAllCategories(),
        _categoryService.getCategoryTree(),
      ]);
      
      emit(CategoryLoaded(
        categories: categoriesResult[0],
        categoryTree: categoriesResult[1],
      ));
    } catch (e) {
      emit(CategoryError(_getErrorMessage(e)));
    }
  }

  /// Load only category tree
  Future<void> loadCategoryTree() async {
    emit(CategoryLoading());
    try {
      final tree = await _categoryService.getCategoryTree();
      emit(CategoryLoaded(categories: [], categoryTree: tree));
    } catch (e) {
      emit(CategoryError(_getErrorMessage(e)));
    }
  }

  String _getErrorMessage(dynamic error) {
    if (error.toString().contains('SocketException') ||
        error.toString().contains('Connection')) {
      return 'Không thể kết nối đến server';
    }
    return 'Không thể tải danh mục. Vui lòng thử lại.';
  }
}
