import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/store/data/models/store_model.dart';
import 'package:souqplus_vendor_app/features/store/domain/usecases/store_usecases.dart';

part 'store_state.dart';

class StoreCubit extends Cubit<StoreState> {
  final GetMyStoreUseCase getMyStoreUseCase;
  final UpdateStoreUseCase updateStoreUseCase;

  StoreCubit({
    required this.getMyStoreUseCase,
    required this.updateStoreUseCase,
  }) : super(const StoreInitial());

  Future<void> fetchStore() async {
    emit(const StoreLoading());
    final result = await getMyStoreUseCase();
    result.when(
      success: (store) => emit(StoreLoaded(store)),
      failure: (error) => emit(StoreError(error.apiErrorModel.message ?? 'فشل في تحميل بيانات المتجر')),
    );
  }

  Future<void> updateStore(Map<String, dynamic> data) async {
    emit(const StoreUpdating());
    final result = await updateStoreUseCase(data);
    result.when(
      success: (store) => emit(StoreUpdateSuccess(store)),
      failure: (error) => emit(StoreError(error.apiErrorModel.message ?? 'فشل في تحديث بيانات المتجر')),
    );
  }
}
