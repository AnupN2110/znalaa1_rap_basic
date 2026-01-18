@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Carrier details'
@Metadata.ignorePropagatedAnnotations: true
define view entity znalaa1_carrier
  as select from /dmo/carrier
{
  key carrier_id    as CarrierId,
      @Semantics.text: true
      name          as Name,
      currency_code as CurrencyCode
}
