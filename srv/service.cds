using { API_BUSINESS_PARTNER as bupa } from './external/API_BUSINESS_PARTNER';
using { API_MATERIAL_STOCK_SRV as stock } from './external/API_MATERIAL_STOCK_SRV';

service BusinessPartnerService {
    entity BusinessPartner as projection on bupa.A_BusinessPartner;
    entity Supplier as projection on bupa.A_Supplier;
    entity SupplierCompany as projection on bupa.A_SupplierCompany;
    entity SupplierPurchasingOrg as projection on bupa.A_SupplierPurchasingOrg;
}

service MaterialStockService {
    entity MaterialStock as projection on stock.A_MaterialStock;
}