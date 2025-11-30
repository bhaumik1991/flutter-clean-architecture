import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_arch/domain/usecases/get_product_usecase.dart';
import 'package:flutter_clean_arch/presentation/product/product_bloc/product_event.dart';
import 'package:flutter_clean_arch/presentation/product/product_bloc/product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState>{
  final GetProductUseCase productUseCase;

  ProductBloc(this.productUseCase) : super(ProductInitial()){
    on<LoadProducts>((event, emit)async {
      emit(ProductLoading());

      try{
        final list = await productUseCase(event.token);
        emit(ProductLoaded(list));
      } catch(e){
        emit(ProductError(e.toString()));
      }
    });
  }


}