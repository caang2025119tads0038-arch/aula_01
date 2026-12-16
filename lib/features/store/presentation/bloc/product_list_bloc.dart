import 'package:aula_01/features/store/domain/entities/product.dart';
import 'package:aula_01/features/store/infra/data/product_repository.dart';
import 'package:aula_01/features/store/presentation/bloc/product_list_event.dart';
import 'package:aula_01/features/store/presentation/bloc/product_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  final ProductRepository produtctRepo = ProductRepository();
  List<Product> data = [];
  bool ordemCrescente = true;

  ProductListBloc() : super(ProductListLoading()) {
    on<ProductListInitialize>((event, emit) async {
      try {
        data = await produtctRepo.getAll();
        emit(ProductListSucess(products: data));
      } catch (e) {
        emit(ProdctListFailure(message: 'Algo deu errado...'));
      }
    });

    on<ProductListChangeSort>((event, emit) {
      try {
        ordemCrescente = !ordemCrescente;
        data.sort(
          (a, b) => a.price.compareTo(b.price) * (ordemCrescente ? 1 : -1),
        );
        emit(ProductListSucess(products: data));
      } catch (e) {
        emit(ProdctListFailure(message: 'Ocorreu um erro...'));
      }
    });

    on<ProductListSearch>((event, emit) async {
      emit(ProductListLoading());
      try {
        data = await produtctRepo.search(text: event.text);
        emit(ProductListSucess(products: data));
      } catch (e) {
        emit(ProdctListFailure(message: 'Ocorreu um erro...'));
      }
    });

    add(ProductListInitialize());
  }
}
