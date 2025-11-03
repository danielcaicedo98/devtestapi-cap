const cds = require('@sap/cds');

module.exports = async (srv) => {
  const remote = await cds.connect.to('API_BUSINESS_PARTNER');

  srv.on('READ', ['BusinessPartner', 'Supplier', 'SupplierCompany', 'SupplierPurchasingOrg'], async (req) => {
    return remote.run(req.query);
  });
};
