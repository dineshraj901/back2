@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'purchase request - search help'
@Metadata.ignorePropagatedAnnotations: true
define root view  entity zc_valuereq provider contract transactional_query as projection on zi_valuereq
{
 key RequestForQuotation ,
 CorrespncInternalReference
}
