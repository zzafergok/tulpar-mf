# Adding a New Feature

This guide explains how to add a new feature to the `flutter-template` project following the established feature-first clean architecture.

We will use a hypothetical `Product` feature as an example.

## Step 1: Create the Domain Entity

Create a new file `lib/features/products/domain/entities/product.dart`. Define the entity using `freezed` for immutability.

```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';

@freezed
sealed class Product with _$Product {
  const factory Product({
    required String id,
    required String name,
    required double price,
  }) = _Product;
}
```

## Step 2: Define the Repository Interface

Create `lib/features/products/domain/repositories/products_repository.dart`.

```dart
import '../../../../core/result/result.dart';
import '../entities/product.dart';

abstract interface class ProductsRepository {
  Future<Result<List<Product>>> getProducts();
}
```

## Step 3: Implement the Data Layer

Create the DTO, data sources, and JSON serialization.

### DTO: `lib/features/products/data/models/product_dto.dart`

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/product.dart';

part 'product_dto.freezed.dart';
part 'product_dto.g.dart';

@freezed
sealed class ProductDto with _$ProductDto {
  const factory ProductDto({
    required String id,
    required String name,
    required double price,
  }) = _ProductDto;

  factory ProductDto.fromJson(Map<String, dynamic> json) => _$ProductDtoFromJson(json);

  Product toEntity() => Product(id: id, name: name, price: price);
}
```

### Data Sources

Implement `DioProductsRemoteDataSource` and `SharedPrefsProductsLocalDataSource` in `lib/features/products/data/data_sources/`.

## Step 4: Implement the Repository

Create `lib/features/products/data/repositories/products_repository_impl.dart`.

```dart
class ProductsRepositoryImpl implements ProductsRepository {
  ProductsRepositoryImpl({required this.remoteDataSource});
  final ProductsRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<Product>>> getProducts() async {
    // Implementation using search/fetch logic
  }
}
```

## Step 5: Write Use Cases

Create `lib/features/products/domain/use_cases/get_products_use_case.dart`.

```dart
class GetProductsUseCase {
  GetProductsUseCase(this.repository);
  final ProductsRepository repository;

  Future<Result<List<Product>>> execute() => repository.getProducts();
}
```

## Step 6: Create Riverpod Providers

Create `lib/features/products/presentation/providers/products_providers.dart`.

```dart
final productsRepositoryProvider = Provider<ProductsRepository>((ref) {
  return ProductsRepositoryImpl(remoteDataSource: ref.watch(productsRemoteDataSourceProvider));
});

final getProductsUseCaseProvider = Provider<GetProductsUseCase>((ref) {
  return GetProductsUseCase(ref.watch(productsRepositoryProvider));
});
```

## Step 7: Create the AsyncNotifier Controller

Create `lib/features/products/presentation/notifiers/products_controller.dart`.

```dart
@riverpod
class ProductsController extends _$ProductsController {
  @override
  Future<List<Product>> build() async {
    final result = await ref.read(getProductsUseCaseProvider).execute();
    return result.when(
      success: (data) => data,
      failure: (failure) => throw FailureException(failure),
    );
  }
}
```

## Step 8: Create Derived View State

Define the view state in `lib/features/products/presentation/providers/products_view_state.dart`.

```dart
final productsViewStateProvider = Provider<AsyncViewState<List<Product>>>((ref) {
  return ref.watch(productsControllerProvider).toAsyncViewState();
});
```

## Step 9: Build the Screen

Use `AsyncViewStateBuilder` in `lib/features/products/presentation/screens/products_screen.dart`.

```dart
class ProductsScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(productsViewStateProvider);
    return Scaffold(
      body: AsyncViewStateBuilder(
        state: state,
        dataBuilder: (products) => ListView(...),
      ),
    );
  }
}
```

## Step 10: Register Route

Update `lib/app/router/app_routes.dart` and `lib/app/router/app_route_data.dart`.

## Step 11: Localisation

Add keys to `l10n/app_en.arb` and `l10n/app_tr.arb`.

## Step 12: Run Code Generation

```bash
dart run build_runner build --delete-conflicting-outputs
```
