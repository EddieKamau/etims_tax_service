import 'package:etims_tax_service/src/models/tax_response_model.dart';

class VscuBranchesResponseModel extends TaxResponseModel {
  VscuBranchesResponseModel.fromMap(Map map) : super.fromMap(map){
    bhfList = map['data']?['bhfList'] == null ? null : List<Map>.from(map['data']?['bhfList']);
  }

  List<Map>? bhfList;

  
}