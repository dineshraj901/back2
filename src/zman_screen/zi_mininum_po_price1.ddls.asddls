@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZI_MININUM_PO_PRICE'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_MININUM_PO_PRICE1 as select from I_PurchaseOrderItemAPI01
{
    key Material,
    DocumentCurrency,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
    min( NetPriceAmount ) as MinPrice
} where   PurchaseOrderItemCategory = '0'
  and IsReturnsItem             is initial
  and PurchasingDocumentDeletionCode is initial
group by Material,
DocumentCurrency

