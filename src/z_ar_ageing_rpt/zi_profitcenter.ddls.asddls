@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PROFIT CENTER'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define root view entity ZI_PROFITCENTER as select from I_ProfitCenter
{
    key ControllingArea,
    key ProfitCenter,
  
    CompanyCode
    
}
