@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'VALUE REQUEST FOR RFQ'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_VALID_AGAINRFQ  provider contract transactional_query as projection on ZI_VALID_AGAINRFQ
{
    key PurchaseOrder,
     YY1_RFQ_NO_PDH as RequestForQuotation 
}
