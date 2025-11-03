const cds = require('@sap/cds');

module.exports = cds.service.impl(async function() {
  const external = await cds.connect.to('CE_PURCHASEORDER_0001');

  this.on('READ', 'PurchaseOrders', async req => {
    return external.run(req.query);
  });
});
