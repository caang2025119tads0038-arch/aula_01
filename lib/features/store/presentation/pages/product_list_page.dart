import 'package:aula_01/features/store/domain/entities/product.dart';
import 'package:aula_01/features/store/presentation/bloc/product_list_bloc.dart';
import 'package:aula_01/features/store/presentation/bloc/product_list_event.dart';
import 'package:aula_01/features/store/presentation/bloc/product_list_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductListPage extends StatelessWidget {
  final TextEditingController ctrl = TextEditingController();
  ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => ProductListBloc(),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(56),
          child: BlocBuilder<ProductListBloc, ProductListState>(
            builder: (context, state) => AppBar(
              title: Text('Produtos'),
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              elevation: 2,
              actions: state is ProductListSucess
                  ? [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.search, color: Colors.white),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.shopping_cart, color: Colors.white),
                      ),
                      IconButton(
                        onPressed: () => context.read<ProductListBloc>().add(
                          ProductListChangeSort(),
                        ),
                        icon: Icon(Icons.sort),
                      ),
                    ]
                  : [],
            ),
          ),
        ),
        body: Column(
          children: [
            Builder(
              builder: (context) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: SearchBar(
                  controller: ctrl,
                  autoFocus: true,
                  hintText: 'Search for a product',
                  trailing: [
                    IconButton(onPressed: () {}, icon: Icon(Icons.cancel)),
                  ],
                  onChanged: (value) => context.read<ProductListBloc>().add(
                    ProductListSearch(text: value),
                  ),
                ),
              ),
            ),
            Expanded(
              child: BlocBuilder<ProductListBloc, ProductListState>(
                builder: (context, state) {
                  if (state is ProductListSucess) {
                    return ListView.builder(
                      itemCount: state.products.length,
                      itemBuilder: (BuildContext context, int i) {
                        Product product = state.products[i];
                        return Card(
                          elevation: 0.5,
                          child: ListTile(
                            title: Text(product.name),
                            subtitle: Text(
                              '${product.category} - ${product.identifier}',
                            ),
                            leading: Image.network(product.url),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text('€${product.price}'),
                                SizedBox(width: 4),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.star_rounded,
                                      color: Colors.indigo,
                                    ),
                                    SizedBox(width: 2),
                                    Text('${product.rating}'),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }
                  if (state is ProdctListFailure) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline_outlined,
                          color: Colors.redAccent,
                          size: 40,
                        ),
                        SizedBox(height: 8),
                        Center(child: Text(state.message)),
                      ],
                    );
                  }

                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Center(child: CircularProgressIndicator())],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
