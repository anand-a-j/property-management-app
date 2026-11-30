# Naseem

# Build Runner

dart pub run build_runner build --delete-conflicting-outputs


# go router

GoRoute(
path: '/store/:id',
builder: (context, state) {
final id = state.pathParameters['id']!;
return StoreDetailsScreen(id: id);
},
),
🔹 Navigate
context.go('/store/123');

GoRoute(
path: '/products',
builder: (context, state) {
final search = state.uri.queryParameters['search'];
final page = state.uri.queryParameters['page'];

    return ProductScreen(
      search: search,
      page: page != null ? int.parse(page) : 1,
    );

},
),
🔹 Navigate
context.go('/products?search=shoes&page=2');

class Store {
final String id;
final String name;

Store({required this.id, required this.name});
}
🔹 Route
GoRoute(
path: '/create-store',
pageBuilder: (context, state) {
final store = state.extra as Store;

    return FadeTransitionPage(
      page: CreateStoreDetailsScreen(store: store),
    );

},
),

# Naseem
