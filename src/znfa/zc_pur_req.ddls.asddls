@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase requisition Consumption'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_PUR_REQ
  provider contract transactional_query
  as projection on ZI_PUR_REQ
{
  key PurchaseRequisition
}
