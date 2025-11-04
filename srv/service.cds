using { CE_PURCHASEORDER_0001 as externalPO } from './external/CE_PURCHASEORDER_0001';

service MyPurchaseOrderService {
  entity PurchaseOrders as projection on externalPO.PurchaseOrder {
    key PurchaseOrder as ID,
    Supplier,
    CompanyCode,
    PurchasingOrganization,
    PurchasingGroup,
    PurchasingProcessingStatus
  };
}
