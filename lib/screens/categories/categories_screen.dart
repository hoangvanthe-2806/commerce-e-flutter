import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_colors.dart';
import '../../cubits/category/category_cubit.dart';
import '../../cubits/category/category_state.dart';
import '../../models/category.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/common/empty_error_widget.dart';
import '../product/product_list_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  int? _selectedCategoryId;

  @override
  void initState() {
    super.initState();
    context.read<CategoryCubit>().loadCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Danh mục'),
        backgroundColor: AppColors.surface,
        elevation: 0,
      ),
      body: BlocBuilder<CategoryCubit, CategoryState>(
        builder: (context, state) {
          if (state is CategoryLoading) {
            return const LoadingWidget();
          }
          
          if (state is CategoryError) {
            return ErrorDisplayWidget(
              message: state.message,
              onRetry: () => context.read<CategoryCubit>().loadCategories(),
            );
          }
          
          if (state is CategoryLoaded) {
            final categories = state.categoryTree;
            
            if (categories.isEmpty) {
              return const EmptyWidget(
                title: 'Chưa có danh mục',
                icon: Icons.category_outlined,
              );
            }
            
            return Row(
              children: [
                // Left sidebar - parent categories
                Container(
                  width: 100,
                  color: AppColors.surfaceVariant,
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final isSelected = _selectedCategoryId == category.id ||
                          (_selectedCategoryId == null && index == 0);
                      
                      // Set initial selection
                      if (_selectedCategoryId == null && index == 0) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          setState(() => _selectedCategoryId = category.id);
                        });
                      }
                      
                      return _ParentCategoryItem(
                        category: category,
                        isSelected: isSelected,
                        onTap: () {
                          setState(() => _selectedCategoryId = category.id);
                        },
                      );
                    },
                  ),
                ),
                
                // Right content - child categories
                Expanded(
                  child: _buildChildCategories(categories),
                ),
              ],
            );
          }
          
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildChildCategories(List<Category> categories) {
    final selectedCategory = categories.firstWhere(
      (c) => c.id == _selectedCategoryId,
      orElse: () => categories.first,
    );

    // If no children, show the category products directly
    if (selectedCategory.children == null || selectedCategory.children!.isEmpty) {
      return _buildCategoryProducts(selectedCategory);
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.9,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
      ),
      itemCount: selectedCategory.children!.length + 1, // +1 for "All" option
      itemBuilder: (context, index) {
        if (index == 0) {
          // "All products" in this category
          return _ChildCategoryItem(
            name: 'Tất cả',
            icon: Icons.apps,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductListScreen(
                    categoryId: selectedCategory.id,
                    categoryName: selectedCategory.name,
                  ),
                ),
              );
            },
          );
        }
        
        final child = selectedCategory.children![index - 1];
        return _ChildCategoryItem(
          name: child.name,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductListScreen(
                  categoryId: child.id,
                  categoryName: child.name,
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildCategoryProducts(Category category) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.shopping_bag_outlined,
              size: 48,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            category.name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductListScreen(
                    categoryId: category.id,
                    categoryName: category.name,
                  ),
                ),
              );
            },
            child: const Text('Xem sản phẩm'),
          ),
        ],
      ),
    );
  }
}

class _ParentCategoryItem extends StatelessWidget {
  final Category category;
  final bool isSelected;
  final VoidCallback onTap;

  const _ParentCategoryItem({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.surface : Colors.transparent,
          border: Border(
            left: BorderSide(
              color: isSelected ? AppColors.primary : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Text(
          category.name,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            color: isSelected ? AppColors.primary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _ChildCategoryItem extends StatelessWidget {
  final String name;
  final IconData? icon;
  final VoidCallback onTap;

  const _ChildCategoryItem({
    required this.name,
    this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              boxShadow: AppColors.cardShadow,
            ),
            child: Icon(
              icon ?? Icons.category_outlined,
              size: 28,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
