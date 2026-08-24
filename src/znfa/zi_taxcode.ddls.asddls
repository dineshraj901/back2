@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Tax Code'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_TAXCODE
  as select from I_TaxCodeText
  // composition of target_data_source_name as _association_name
{
  key TaxCode,
  key TaxCalculationProcedure,
  key Language,
      TaxCodeName
      //  _association_name // Make association public
}
