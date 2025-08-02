import 'package:etims_tax_service/src/models/tax_response_model.dart';

class VscuNoticesResponseModel extends TaxResponseModel {
  VscuNoticesResponseModel.fromMap(Map map) : super.fromMap(map){
    noticeList = map['data']?['noticeList'] == null ? null : List<Map>.from(map['data']?['noticeList']);
  }

  List<Map>? noticeList;

  
}