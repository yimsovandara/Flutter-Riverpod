// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(products)
final productsProvider = ProductsProvider._();

final class ProductsProvider
    extends
        $FunctionalProvider<
          List<ProductModel>,
          List<ProductModel>,
          List<ProductModel>
        >
    with $Provider<List<ProductModel>> {
  ProductsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productsHash();

  @$internal
  @override
  $ProviderElement<List<ProductModel>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<ProductModel> create(Ref ref) {
    return products(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<ProductModel> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<ProductModel>>(value),
    );
  }
}

String _$productsHash() => r'0edd0de1b64e5f62f16decc93d29b523738d2f05';

@ProviderFor(reducedProducts)
final reducedProductsProvider = ReducedProductsProvider._();

final class ReducedProductsProvider
    extends
        $FunctionalProvider<
          List<ProductModel>,
          List<ProductModel>,
          List<ProductModel>
        >
    with $Provider<List<ProductModel>> {
  ReducedProductsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reducedProductsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reducedProductsHash();

  @$internal
  @override
  $ProviderElement<List<ProductModel>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<ProductModel> create(Ref ref) {
    return reducedProducts(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<ProductModel> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<ProductModel>>(value),
    );
  }
}

String _$reducedProductsHash() => r'a5051958a77d2421ecebbe79d028622ae1f57a18';
