@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'test interface'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zi_test
  as select from I_BillingDocument
  //composition of target_data_source_name as _association_name
{

  key BillingDocument,
      BillingDocumentDate,
      BillingDocumentCategory

      //_association_name // Make association public
}
