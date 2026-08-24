@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'VALUE REQUEST FOR RFQ'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZC_VALUERFQ as select from ZI_RFQVALUE
{
    key RequestForQuotation,
    CorrespncInternalReference,
    man
    
}
