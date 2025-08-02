import 'package:etims_tax_service/src/models/tax_response_model.dart';

class VscuItemClassResponseModel extends TaxResponseModel {
  VscuItemClassResponseModel.fromMap(Map map) : super.fromMap(map){
    itemClsList = map['data']?['itemClsList'] == null ? null : List<Map>.from(map['data']?['itemClsList']);
  }

  List<Map>? itemClsList;

  
}