const cds = require('@sap/cds');

module.exports = async (srv) => {
  const remote = await cds.connect.to('API_MATERIAL_STOCK_SRV');

  srv.on('READ', 'MaterialStock', async (req) => {
    return remote.run(req.query);
  });
};
