using { sfc } from '../db/schema';

service ShopFloorService @(path: '/odata/v4/ShopFloor') {

  // ─── Production Lines ──────────────────────────────────────────────────────
  @readonly
  entity ProductionLines as projection on sfc.ProductionLines;

  // ─── Production Orders ─────────────────────────────────────────────────────
  entity ProductionOrders as projection on sfc.ProductionOrders {
    *,
    Line.LineName as LineName : String,
    Line.Plant    as Plant    : String,
  } actions {
    action setOnHold()    returns ProductionOrders;
    action resume()       returns ProductionOrders;
    action complete()     returns ProductionOrders;
  };

  // ─── Work Orders ───────────────────────────────────────────────────────────
  entity WorkOrders as projection on sfc.WorkOrders;

  // ─── Annotations ───────────────────────────────────────────────────────────
  annotate ProductionOrders with @(
    UI.HeaderInfo: {
      TypeName       : 'Production Order',
      TypeNamePlural : 'Production Orders',
      Title          : { Value: OrderID },
      Description    : { Value: Description }
    },
    UI.SelectionFields: [ Status, Priority, StartDate, EndDate ],
    UI.LineItem: [
      { Value: OrderID,        Label: 'Order ID' },
      { Value: Description,    Label: 'Description' },
      { Value: Material,       Label: 'Material' },
      { Value: LineName,       Label: 'Line' },
      { Value: Status,         Label: 'Status' },
      { Value: Priority,       Label: 'Priority' },
      { Value: PlannedQty,     Label: 'Planned Qty' },
      { Value: ProducedQty,    Label: 'Produced Qty' },
      { Value: StartDate,      Label: 'Start Date' },
      { Value: EndDate,        Label: 'End Date' }
    ],
    UI.FieldGroup #GeneralInfo: {
      Label: 'General Information',
      Data: [
        { Value: OrderID },
        { Value: Description },
        { Value: Material },
        { Value: MaterialNumber },
        { Value: LineName },
        { Value: Plant },
        { Value: Status },
        { Value: Priority }
      ]
    },
    UI.FieldGroup #Quantities: {
      Label: 'Quantities',
      Data: [
        { Value: PlannedQty,  Label: 'Planned' },
        { Value: ProducedQty, Label: 'Produced' },
        { Value: UoM,         Label: 'Unit' }
      ]
    },
    UI.FieldGroup #Dates: {
      Label: 'Dates',
      Data: [
        { Value: StartDate, Label: 'Start Date' },
        { Value: EndDate,   Label: 'End Date' }
      ]
    },
    UI.Facets: [
      {
        $Type  : 'UI.ReferenceFacet',
        Label  : 'General Information',
        Target : '@UI.FieldGroup#GeneralInfo'
      },
      {
        $Type  : 'UI.ReferenceFacet',
        Label  : 'Quantities & Dates',
        Target : '@UI.FieldGroup#Quantities'
      },
      {
        $Type  : 'UI.ReferenceFacet',
        Label  : 'Dates',
        Target : '@UI.FieldGroup#Dates'
      },
      {
        $Type  : 'UI.ReferenceFacet',
        Label  : 'Work Orders',
        Target : 'workOrders/@UI.LineItem'
      }
    ]
  );

  annotate WorkOrders with @(
    UI.LineItem: [
      { Value: OperationID,   Label: 'Operation' },
      { Value: Sequence,      Label: 'Seq.' },
      { Value: Description,   Label: 'Description' },
      { Value: Status,        Label: 'Status' },
      { Value: AssignedTo,    Label: 'Assigned To' },
      { Value: PlannedHours,  Label: 'Planned Hrs' },
      { Value: ActualHours,   Label: 'Actual Hrs' }
    ]
  );

  annotate ProductionLines with @(
    UI.LineItem: [
      { Value: LineID,      Label: 'Line ID' },
      { Value: LineName,    Label: 'Line Name' },
      { Value: Plant,       Label: 'Plant' },
      { Value: Status,      Label: 'Status' },
      { Value: Efficiency,  Label: 'Efficiency (%)' }
    ]
  );
}
