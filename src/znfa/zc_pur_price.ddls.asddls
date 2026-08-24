@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Order Price'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_PUR_PRICE
  provider contract transactional_query
  as projection on ZI_PUR_PRICE
{

  key PurchaseOrder,
  key PurchaseOrderItem,
      Material,
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'

      OrderQuantity,
      PurchaseOrderQuantityUnit,
      OrderPriceUnit,
      NetPriceQuantity,
      DocumentCurrency,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      NetAmount
}
