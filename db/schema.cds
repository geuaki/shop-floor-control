namespace sfc;

using { cuid, managed } from '@sap/cds/common';

// ─── Production Lines ────────────────────────────────────────────────────────
entity ProductionLines {
  key LineID      : String(10);
      LineName    : String(50);
      Plant       : String(20);
      Status      : String(20) enum {
        Active    = 'ACTIVE';
        Idle      = 'IDLE';
        Stopped   = 'STOPPED';
      };
      Efficiency  : Decimal(5,2);   // percentage 0-100
      orders      : Association to many ProductionOrders on orders.Line = $self;
}

// ─── Production Orders ───────────────────────────────────────────────────────
entity ProductionOrders {
  key OrderID         : String(12);
      Description     : String(100);
      Material        : String(40);
      MaterialNumber  : String(18);
      PlannedQty      : Integer;
      ProducedQty     : Integer;
      UoM             : String(3) default 'EA';
      Status          : String(20) enum {
        New           = 'NEW';
        InProgress    = 'IN_PROGRESS';
        Completed     = 'COMPLETED';
        OnHold        = 'ON_HOLD';
      };
      Priority        : String(10) enum {
        Low           = 'LOW';
        Medium        = 'MEDIUM';
        High          = 'HIGH';
      };
      StartDate       : Date;
      EndDate         : Date;
      Line            : Association to ProductionLines;
      workOrders      : Composition of many WorkOrders on workOrders.Order = $self;
}

// ─── Work Orders (Operations) ─────────────────────────────────────────────────
entity WorkOrders {
  key OperationID   : String(12);
      Order         : Association to ProductionOrders;
      Description   : String(100);
      Status        : String(20) enum {
        Pending     = 'PENDING';
        InProgress  = 'IN_PROGRESS';
        Done        = 'DONE';
        Blocked     = 'BLOCKED';
      };
      AssignedTo    : String(50);
      PlannedHours  : Decimal(5,2);
      ActualHours   : Decimal(5,2);
      Sequence      : Integer;
}
