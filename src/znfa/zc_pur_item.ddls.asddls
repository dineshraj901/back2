@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Order Item Consumption'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_PUR_ITEM
  provider contract transactional_query
  as projection on ZI_PUR_ITEM
{
  key PurchaseOrder,
  key PurchaseOrderItem,
      PurchaseRequisition,
      PurchaseRequisitionItem,
      Material,
      ProductDescription,
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      OrderQuantity,
      PurchaseOrderQuantityUnit,
      OrderPriceUnit,
      NetPriceQuantity,
      DocumentCurrency,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      NetAmount,
      ProjectElement,
      Project,
      ProjectDescription,
      TaxCode,
      TaxCodeName,
      TaxPer,
      TaxAmount
}
