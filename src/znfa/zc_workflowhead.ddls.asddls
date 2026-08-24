@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Workflow header'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_WORKFLOWHEAD
  provider contract transactional_query
  as projection on ZI_WORKFLOWHEAD
{
  key Nfa,
  key Purchasinggroup,
  key Message,
  key PurchaseOrder,

      _Item : redirected to composition child ZC_WORKFLOWITEM
}
