import 'package:etims_tax_service/src/models/tax_response_model.dart';

class VscuCodesResponseModel extends TaxResponseModel {
  VscuCodesResponseModel.fromMap(Map map) : super.fromMap(map){
    codes = map['data']?['clsList'] == null ? null : List<Map>.from(map['data']?['clsList']);
  }

  List<Map>? codes;

  
}