import 'package:etims_tax_service/src/models/tax_response_model.dart';

class VscuPurchaseSalesResponseModel extends TaxResponseModel {
  VscuPurchaseSalesResponseModel.fromMap(Map map) : super.fromMap(map){
    saleList = map['data']?['saleList'] == null ? null : List<Map>.from(map['data']?['saleList']);
  }

  List<Map>? saleList;

  
}