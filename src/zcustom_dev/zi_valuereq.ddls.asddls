@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'GET THE RequestForQuotation DETAILS'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_VALUEREQ
 as select from I_Requestforquotation_Api01
{
    
    key RequestForQuotation,
    CorrespncInternalReference
}
