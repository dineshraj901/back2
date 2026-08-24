@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'UOM'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_UOM
  provider contract transactional_query
  as projection on ZI_UOM
{
  key Product,
      PurchaseOrderQuantityUnit
}
