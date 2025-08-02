import 'package:etims_tax_service/src/models/tax_response_model.dart';

class VscuProductsResponseModel extends TaxResponseModel {
  VscuProductsResponseModel.fromMap(Map map) : super.fromMap(map){
    itemList = map['data']?['itemList'] == null ? null : List<Map>.from(map['data']?['itemList']);
  }

  List<Map>? itemList;

  
}