@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'DMO_CONNECTION'
@Metadata.ignorePropagatedAnnotations: true
@UI.headerInfo:{typeName: 'ZNALAA1_CONNECTION',
                typeNamePlural: 'Connections'}
@Search.searchable: true
define view entity ZNALAA1_CONNECTION
  as select from /dmo/connection as connection
  association [1..*] to ZNALAA1_flight  as _flight  on  $projection.CarrierId    = _flight.CarrierId
                                                    and $projection.ConnectionId = _flight.ConnectionId

  association [1..1] to znalaa1_carrier as _carrier on  $projection.CarrierId = _carrier.CarrierId
{

      @UI.facet: [{ position: 10,
                    purpose: #STANDARD,
                    type: #IDENTIFICATION_REFERENCE,
                    label: 'Detailed Page' },

                  { position: 20,
                    purpose: #STANDARD,
                    type: #LINEITEM_REFERENCE,
                    label: 'Flight details',
                    targetElement: '_flight' }]

      @UI.lineItem: [{ position: 10,
                       label: 'Carrier' }]
      @UI.identification: [{ position: 10 }]
      @ObjectModel.text.association: '_carrier'
  key carrier_id      as CarrierId,
      @UI.lineItem: [{ position: 20  }]
      @UI.identification: [{ position: 20 }]
  key connection_id   as ConnectionId,
      @UI.lineItem: [{ position: 30  }]
      @UI.selectionField: [{ position: 10 }]
      @UI.identification: [{ position: 30 }]
      @Search.defaultSearchElement: true
      @Consumption.valueHelpDefinition: [{ entity.name: 'ZNALAA1_AIRPORT',
                                           entity.element: 'AirportId' }]
      airport_from_id as AirportFromId,
      @UI.lineItem: [{ position: 40  }]
      @UI.identification: [{ position: 40 }]
      @Search.defaultSearchElement: true
      airport_to_id   as AirportToId,
      @UI.lineItem: [{ position: 50  }]
      @UI.identification: [{ position: 50 }]
      departure_time  as DepartureTime,
      @UI.lineItem: [{ position: 60  }]
      @UI.identification: [{ position: 60 }]
      arrival_time    as ArrivalTime,
      @UI.lineItem: [{ position: 70  }]
      @UI.identification: [{ position: 70 }]
      distance        as Distance,
      @UI.lineItem: [{ position: 80  }]
      @UI.identification: [{ position: 80 }]
      distance_unit   as DistanceUnit,
      _flight,
      _carrier
}
