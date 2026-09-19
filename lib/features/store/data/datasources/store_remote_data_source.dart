import 'package:souqplus_vendor_app/features/store/data/models/store_model.dart';

abstract class StoreRemoteDataSource {
  Future<StoreModel> getMyStore();
  Future<StoreModel> updateStore(Map<String, dynamic> data);
}

class StoreRemoteDataSourceImpl implements StoreRemoteDataSource {
  // final ApiConsumer _api;
  // StoreRemoteDataSourceImpl(this._api);

  @override
  Future<StoreModel> getMyStore() async {
    // TODO: replace with real API call
    // final response = await _api.get(ApiEndpoints.vendorStore);
    // return StoreModel.fromJson(response);

    await Future.delayed(const Duration(milliseconds: 600));
    return StoreModel.mock();
  }

  @override
  Future<StoreModel> updateStore(Map<String, dynamic> data) async {
    // TODO: replace with real API call
    // final response = await _api.patch(ApiEndpoints.vendorStore, data: data, isFromData: data.containsKey('logo'));
    // return StoreModel.fromJson(response);

    await Future.delayed(const Duration(milliseconds: 700));
    final mock = StoreModel.mock();
    return StoreModel(
      id: mock.id,
      storeName: data['store_name'] as String? ?? mock.storeName,
      ownerName: data['owner_name'] as String? ?? mock.ownerName,
      phone: data['phone'] as String? ?? mock.phone,
      email: mock.email,
      city: data['city'] as String? ?? mock.city,
      address: data['address'] as String? ?? mock.address,
      description: data['description'] as String? ?? mock.description,
      logoUrl: mock.logoUrl,
      hasDelivery: data['has_delivery'] as bool? ?? mock.hasDelivery,
      deliveryFee:
          (data['delivery_fee'] as num?)?.toDouble() ?? mock.deliveryFee,
      isOpen: data['is_open'] as bool? ?? mock.isOpen,
      rating: mock.rating,
      productsCount: mock.productsCount,
    );
  }
}
