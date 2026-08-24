@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'VALUE REQUEST FOR RFQ'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_VALID_AGAINRFQ as select from I_PurchaseOrderAPI01
{
   key PurchaseOrder ,
   YY1_RFQ_NO_PDH
}
