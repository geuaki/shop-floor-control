using ShopFloorService as service from '../../srv/service';

annotate service.ProductionOrders with {
  Status @(
    Common.ValueList: {
      CollectionPath: 'ProductionOrders',
      Parameters: [
        { $Type: 'Common.ValueListParameterOut', LocalDataProperty: Status, ValueListProperty: 'Status' }
      ]
    },
    Common.ValueListWithFixedValues: true,
    UI.Hidden: false
  );
  Priority @(
    Common.ValueList: {
      CollectionPath: 'ProductionOrders',
      Parameters: [
        { $Type: 'Common.ValueListParameterOut', LocalDataProperty: Priority, ValueListProperty: 'Priority' }
      ]
    },
    Common.ValueListWithFixedValues: true
  );
  Line @(
    Common.Text: Line.LineName,
    Common.TextArrangement: #TextFirst,
    Common.ValueList: {
      CollectionPath: 'ProductionLines',
      Parameters: [
        { $Type: 'Common.ValueListParameterOut',    LocalDataProperty: Line_LineID,  ValueListProperty: 'LineID'   },
        { $Type: 'Common.ValueListParameterDisplay',                                  ValueListProperty: 'LineName' },
        { $Type: 'Common.ValueListParameterDisplay',                                  ValueListProperty: 'Plant'    }
      ]
    }
  );
};

annotate service.WorkOrders with @(
  UI.LineItem: [
    { Value: Sequence,     Label: 'Seq.' },
    { Value: OperationID,  Label: 'Operation ID' },
    { Value: Description,  Label: 'Description' },
    { Value: Status,       Label: 'Status' },
    { Value: AssignedTo,   Label: 'Assigned To' },
    { Value: PlannedHours, Label: 'Planned Hrs' },
    { Value: ActualHours,  Label: 'Actual Hrs' }
  ]
);