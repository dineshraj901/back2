@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN APPROVAL ITEM'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_MAN_APP_I 
  as select from zman_approval_i
  association to parent ZI_MAN_APP_H as _HEADER on  $projection.Man             = _HEADER.Man
                                                and $projection.RfqNo           = _HEADER.Rfqno
                                                and $projection.Purchasinggroup = _HEADER.Purchasinggroup
                                                and $projection.approval_no     = _HEADER.approval_no

{
  key zman_approval_i.man             as Man,
  key zman_approval_i.rfq_no          as RfqNo,
  key zman_approval_i.purchasinggroup as Purchasinggroup,
  key zman_approval_i.level_no        as LevelNo,
 key zman_approval_i.approval_no     as approval_no,
      zman_approval_i.reject_ind      as Reject_ind,
      zman_approval_i.rej_remarks     as Rejremarks,
     zman_approval_i.status          as Status,
      zman_approval_i.approved_by     as ApprovedBy,
      zman_approval_i.approvername    as ApproverName,
     zman_approval_i.approved_on     as ApprovedOn,
      zman_approval_i.change_on       as ChangeOn,
      zman_approval_i.change_by       as ChangeBy,
      reject_on,
      _HEADER
} 
