@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Workflow Item'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZC_WORKFLOWITEM
  as projection on ZI_WORKFLOWITEM
{
  key    Nfa,
  key    Purchasinggroup,
  key    PurchaseOrder,
  key    Message,
  key    ApprovalInd,
  key    RejectionInd,
  key    Users,
         LevelNo,
         Nextuser,
//         Createdat,
//         CreatedBy,
//         RejectedBy,
//         RejectedAt,
         RejectionReason,
         UserName,

         _Header : redirected to parent ZC_WORKFLOWHEAD
}
