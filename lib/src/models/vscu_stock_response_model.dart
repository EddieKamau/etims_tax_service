import 'package:etims_tax_service/src/models/tax_response_model.dart';

class VscuStockResponseModel extends TaxResponseModel {
  VscuStockResponseModel.fromMap(Map map) : super.fromMap(map){
    stockList = map['data']?['stockList'] == null ? null : List<Map>.from(map['data']?['stockList']);
  }

  List<Map>? stockList;

  
}