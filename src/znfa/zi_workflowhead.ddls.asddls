@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Workflow header'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_WORKFLOWHEAD
  as select from zdb_app_head
  composition [0..*] of ZI_WORKFLOWITEM as _Item
  // composition of target_data_source_name as _association_name
{
  key nfa             as Nfa,
  key purchasinggroup as Purchasinggroup,
  key message         as Message,
  key purchaseorder   as PurchaseOrder,
      // _association_name // Make association public
      _Item
}
