@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CUST AGEING'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_REF_CUST
  as select distinct from I_OperationalAcctgDocItem
  //composition of target_data_source_name as _association_name
{

  key AccountingDocument,
  key FiscalYear,
  key CompanyCode,
      Reference2IDByBusinessPartner
      //  _association_name // Make association public
}
where
  Reference2IDByBusinessPartner <> ''
