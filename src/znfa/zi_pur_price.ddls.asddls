@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Order Price'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PUR_PRICE
  as select from I_PurchaseOrderItemAPI01
  //composition of target_data_source_name as _association_name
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
      // NetAmount
      //  _association_name // Make association public
}
where
  PurchasingDocumentDeletionCode <> 'L'
