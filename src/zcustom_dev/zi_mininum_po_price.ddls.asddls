@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MININUM PO PRICE ENTITY FOR INTERFACE VEIW'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_MININUM_PO_PRICE
  as select from I_PurchaseOrderItemAPI01
{
    key Material,
    DocumentCurrency,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
    min( NetPriceAmount ) as MinPrice
}
group by Material,
DocumentCurrency
