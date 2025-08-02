import 'package:etims_tax_service/src/models/tax_response_model.dart';

class VscuCustomerResponseModel extends TaxResponseModel {
  VscuCustomerResponseModel.fromMap(Map map) : super.fromMap(map){
    custList = map['data']?['custList'] == null ? null : List<Map>.from(map['data']?['custList']);
  }

  List<Map>? custList;

  
}