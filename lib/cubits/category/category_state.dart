import 'package:equatable/equatable.dart';
import '../../models/category.dart';

abstract class CategoryState extends Equatable {
  const CategoryState();

  @override
  List<Object?> get props => [];
}

class CategoryInitial extends CategoryState {}

class CategoryLoading extends CategoryState {}

class CategoryLoaded extends CategoryState {
  final List<Category> categories;
  final List<Category> categoryTree;

  const CategoryLoaded({
    required this.categories,
    required this.categoryTree,
  });

  @override
  List<Object?> get props => [categories, categoryTree];
}

class CategoryError extends CategoryState {
  final String message;

  const CategoryError(this.message);

  @override
  List<Object?> get props => [message];
}
