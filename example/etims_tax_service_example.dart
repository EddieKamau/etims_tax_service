
import 'package:etims_tax_service/etims_tax_service.dart';
import 'package:etims_tax_service/src/models/sale_product_model.dart';

void main() {
  final EtimsTaxService etimsTaxService = EtimsTaxService(
    baseUrl: 'http://etims.saharafcs.com:8088',
    companyTaxPin: 'P052364069I',
    branchId: '01',
    deviceSerialNumber: 'MXL9193L4F-1'
  );

  etimsTaxService.postSale(
    invoiceNumber: 1234,
    traderInvoiceNumber: '343',
    originalInvoiceNumber: 1234,

    saleDate: DateTime.now(), 
    registrantId: '', 
    registrantName: '', 
    modifierId: '', 
    modifierName: '',
    saleProducts: [
      SaleProductModel(
        itemCode: '01', 
        itemName: 'DIESEL', 
        quantity: 2, 
        price: 165.4,
        quantityUnitCode: 'L'
      )
    ]

  );
}
