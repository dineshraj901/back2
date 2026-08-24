@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CUSTOMER AGEING'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.supportedCapabilities: [

  #CDS_MODELING_DATA_SOURCE,

  #CDS_MODELING_ASSOCIATION_TARGET

]

define root view entity ZC_CUST_AGEING
  provider contract transactional_query
  as projection on ZI_CUST_AGEING
{
  key   CompanyCode,
  key   AccountingDocument,
  key   FiscalYear,
  key   Customer,
        WBSElementInternalID,
        Project,
        Reference2IDByBusinessPartner
}
