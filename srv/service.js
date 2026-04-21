const cds = require('@sap/cds');

module.exports = class ShopFloorService extends cds.ApplicationService {

  async init() {
    const { ProductionOrders } = this.entities;

    // ─── Action: Set On Hold ──────────────────────────────────────────────────
    this.on('setOnHold', ProductionOrders, async (req) => {
      const { OrderID } = req.params[0];
      const order = await SELECT.one.from(ProductionOrders).where({ OrderID });

      if (!order) return req.error(404, `Order ${OrderID} not found`);
      if (order.Status === 'COMPLETED')
        return req.error(400, `Completed orders cannot be put on hold`);

      await UPDATE(ProductionOrders)
        .set({ Status: 'ON_HOLD' })
        .where({ OrderID });

      return SELECT.one.from(ProductionOrders).where({ OrderID });
    });

    // ─── Action: Resume ───────────────────────────────────────────────────────
    this.on('resume', ProductionOrders, async (req) => {
      const { OrderID } = req.params[0];
      const order = await SELECT.one.from(ProductionOrders).where({ OrderID });

      if (!order) return req.error(404, `Order ${OrderID} not found`);
      if (order.Status !== 'ON_HOLD')
        return req.error(400, `Only orders on hold can be resumed`);

      await UPDATE(ProductionOrders)
        .set({ Status: 'IN_PROGRESS' })
        .where({ OrderID });

      return SELECT.one.from(ProductionOrders).where({ OrderID });
    });

    // ─── Action: Complete ─────────────────────────────────────────────────────
    this.on('complete', ProductionOrders, async (req) => {
      const { OrderID } = req.params[0];
      const order = await SELECT.one.from(ProductionOrders).where({ OrderID });

      if (!order) return req.error(404, `Order ${OrderID} not found`);
      if (order.Status === 'COMPLETED')
        return req.error(400, `Order is already completed`);

      await UPDATE(ProductionOrders)
        .set({ Status: 'COMPLETED', ProducedQty: order.PlannedQty })
        .where({ OrderID });

      return SELECT.one.from(ProductionOrders).where({ OrderID });
    });

    await super.init();
  }
};
