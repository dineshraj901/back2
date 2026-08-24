@AbapCatalog.sqlViewName: 'ZNFAWFITEM'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Workflow Item'
@Metadata.ignorePropagatedAnnotations: true
define view ZI_WORKFLOWITEM
  as select from zdb_app_item
  association to parent ZI_WORKFLOWHEAD as _Header on  _Header.Nfa             = $projection.Nfa
                                                   and _Header.Purchasinggroup = $projection.Purchasinggroup
                                                   and _Header.PurchaseOrder   = $projection.PurchaseOrder
                                                   and _Header.Message         = $projection.Message
{
  key               nfa             as Nfa,
  key               purchasinggroup as Purchasinggroup,
  key               purchaseorder   as PurchaseOrder,
  key               message         as Message,
  key               appstatus       as ApprovalInd,
  key               rejstatus       as RejectionInd,
  key               users           as Users,
                    level_no        as LevelNo,
                    nextuser        as Nextuser,
//                    createdat       as Createdat,
//                    createdby       as CreatedBy,
//                    rejectedby      as RejectedBy,
//                    rejectedat      as RejectedAt,
                    rejectionrsn    as RejectionReason,
                    user_name       as UserName,

                    _Header
}
