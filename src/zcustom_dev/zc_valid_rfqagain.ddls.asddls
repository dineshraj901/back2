@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PROJECTION : VALIDATION RFQ NO'
@Metadata.ignorePropagatedAnnotations: true
define root view entity  ZC_VALID_RFQAGAIN  provider contract transactional_query as projection on ZI_VALID_RFQAGAIN
{
   key PurchaseOrder,
    YY1_RFQ_NO_PDH as RequestForQuotation
}
