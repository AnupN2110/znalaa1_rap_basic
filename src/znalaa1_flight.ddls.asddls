@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Flight details'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZNALAA1_flight
  as select from /dmo/flight as flight
  association [1..1] to znalaa1_carrier as _carrier on $projection.CarrierId = _carrier.CarrierId
{
      @UI.lineItem: [{ position: 10  }]
      @ObjectModel.text.association: '_carrier'
  key carrier_id     as CarrierId,
      @UI.lineItem: [{ position: 20  }]
  key connection_id  as ConnectionId,
      @UI.lineItem: [{ position: 30  }]
  key flight_date    as FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      @UI.lineItem: [{ position: 40  }]
      price          as Price,
      @UI.lineItem: [{ position: 50  }]
      currency_code  as CurrencyCode,
      @UI.lineItem: [{ position: 60  }]
      plane_type_id  as PlaneTypeId,
      @UI.lineItem: [{ position: 70  }]
      seats_max      as SeatsMax,
      @UI.lineItem: [{ position: 80  }]
      seats_occupied as SeatsOccupied,
      _carrier
}
