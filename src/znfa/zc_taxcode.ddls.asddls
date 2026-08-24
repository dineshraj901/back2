@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Tax Code'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_TAXCODE
  provider contract transactional_query
  as projection on ZI_TAXCODE
{
  key TaxCode,
  key TaxCalculationProcedure,
  key Language,
      TaxCodeName
}
