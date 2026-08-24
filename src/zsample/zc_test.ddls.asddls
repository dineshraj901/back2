@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'test conception'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zc_test
 provider contract transactional_query
  as projection on zi_test
{
  key BillingDocument,
      BillingDocumentDate,
      BillingDocumentCategory
}
